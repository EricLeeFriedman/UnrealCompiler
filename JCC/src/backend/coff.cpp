// The object writer. It produces what LLVM 20 produces for the same module: the same sections,
// symbols, data and linker directives (tools/backend/compare_objects.py checks that).
//
// How it works. Nothing is built per section or per symbol beyond one row in a flat table, and no
// contents are collected: every step is a pass over the module's and the code generator's tables.
//
//   1. Place: each constant, function, variable, initializer entry and unwind entry gets a section
//      and an offset in it. Sections are made as they are first needed.
//   2. Count: every address that has to be patched is classified, so that each section knows how
//      many relocations it has, and every symbol whether something refers to it.
//   3. Name: rows of the symbol table, in order. From here on a symbol is a row number and a bias
//      (a private symbol has no row: it is its section's row plus its offset).
//   4. Lay the file out, and take its memory in one piece.
//   5. Fill: the passes of step 1 again, now copying bytes straight to where they belong.
//   6. Checksums, section headers, symbol table, string table.
//
// Passes 1 and 5 walk the same tables in the same order, so contents need no list of their own and
// relocations come out sorted within a section.
#include "backend/coff.h"

#include "backend/codeview.h"

#include "base/hash.h"

#include <algorithm>
#include <cstdarg>
#include <cstdio>

namespace uc::be {
namespace {

// ---- the format -----------------------------------------------------------------------------------

enum : u32 {
    SCN_CODE = 0x20, SCN_INIT = 0x40, SCN_UNINIT = 0x80, SCN_INFO = 0x200, SCN_REMOVE = 0x800, SCN_COMDAT = 0x1000,
    SCN_NRELOC_OVFL = 0x01000000, SCN_DISCARDABLE = 0x02000000, SCN_EXECUTE = 0x20000000, SCN_READ = 0x40000000, SCN_WRITE = 0x80000000,
    FLAGS_TEXT = SCN_CODE | SCN_EXECUTE | SCN_READ,
    FLAGS_DATA = SCN_INIT | SCN_READ | SCN_WRITE,
    FLAGS_RDATA = SCN_INIT | SCN_READ,
    FLAGS_BSS = SCN_UNINIT | SCN_READ | SCN_WRITE,
    FLAGS_DEBUG = SCN_INIT | SCN_READ | SCN_DISCARDABLE,
    FLAGS_DRECTVE = SCN_INFO | SCN_REMOVE,
};
enum : u8 { SEL_NONE = 0, SEL_NODUPLICATES, SEL_ANY, SEL_SAMESIZE, SEL_EXACTMATCH, SEL_ASSOCIATIVE, SEL_LARGEST };
enum : u16 { REL_ADDR64 = 1, REL_ADDR32 = 2, REL_ADDR32NB = 3, REL_REL32 = 4, REL_SECTION = 10, REL_SECREL = 11 };
enum : u8 { CLASS_EXTERNAL = 2, CLASS_STATIC = 3, CLASS_FILE = 103, CLASS_WEAK_EXTERNAL = 105 };
constexpr u16 TYPE_FUNCTION = 0x20;
constexpr u32 WEAK_SEARCH_ALIAS = 3;
constexpr i32 SECTION_ABSOLUTE = -1, SECTION_DEBUG = -2;
constexpr u32 MAX_SECTIONS_16 = 65279;
constexpr u32 MAX_ALIGN_LOG2 = 13;
constexpr u32 RELOC_SIZE = 10, SECTION_HEADER_SIZE = 40;
constexpr u8 BIGOBJ_CLASS_ID[16] = {0xC7, 0xA1, 0xBA, 0xD1, 0xEE, 0xBA, 0xA9, 0x4B, 0xAF, 0x20, 0xFA, 0xF6, 0x6A, 0xA4, 0xDC, 0xB8};

void put16(u8* p, u32 v) {
    u16 x = static_cast<u16>(v);
    memcpy(p, &x, 2);
}
void put32(u8* p, u32 v) { memcpy(p, &v, 4); }

// ---- the checksum ---------------------------------------------------------------------------------

// CRC-32 as LLVM and MSVC put it in a section's symbol: from 0, not inverted. (In a string literal's name: from all ones.) Eight bytes a step.
struct CrcTables {
    u32 t[8][256];
};
constexpr CrcTables make_crc_tables() {
    CrcTables c = {};
    for (u32 i = 0; i < 256; i++) {
        u32 v = i;
        for (int k = 0; k < 8; k++) v = (v >> 1) ^ ((v & 1) ? 0xEDB88320u : 0u);
        c.t[0][i] = v;
    }
    for (u32 i = 0; i < 256; i++) {
        for (int k = 1; k < 8; k++) c.t[k][i] = (c.t[k - 1][i] >> 8) ^ c.t[0][c.t[k - 1][i] & 255];
    }
    return c;
}
constexpr CrcTables CRC = make_crc_tables();

u32 crc_of(const u8* p, u64 size, u32 crc) {
    for (; size >= 8; p += 8, size -= 8) {
        u32 low, high;
        memcpy(&low, p, 4);
        memcpy(&high, p + 4, 4);
        low ^= crc;
        crc = CRC.t[7][low & 255] ^ CRC.t[6][(low >> 8) & 255] ^ CRC.t[5][(low >> 16) & 255] ^ CRC.t[4][low >> 24] ^
              CRC.t[3][high & 255] ^ CRC.t[2][(high >> 8) & 255] ^ CRC.t[1][(high >> 16) & 255] ^ CRC.t[0][high >> 24];
    }
    for (; size; p++, size--) crc = (crc >> 8) ^ CRC.t[0][(crc ^ *p) & 255];
    return crc;
}

// ---- the tables -----------------------------------------------------------------------------------

// Sections that are not COMDATs and that every module, or many, have: at fixed places in the table.
enum : u32 { S_NONE = 0, S_TEXT, S_DATA, S_BSS, S_FIXED_COUNT };

struct Section {
    u32 name;         // in Writer::names
    u32 flags;
    u8 align_log2;
    u8 selection;     // SEL_*
    u8 pad[2];
    u32 key;          // a COMDAT section's symbol, or the symbol whose section it goes with (SEL_ASSOCIATIVE)
    u32 pool;         // a constant's own section: its entry in Codegen::pool plus one (then there is no key)
    u32 xdata, pdata; // a code section's sections of unwind information
    u32 size;
    u32 reloc_count;
    i32 number;       // in the object's section table, from 1
    u32 row;          // of its symbol
    u32 raw, relocs;  // where its bytes and relocations start in the file
    u32 filled;       // bytes written so far
    u32 relocs_filled;
    u32 checksum;
};
UC_ASSERT_PLAIN_DATA(Section);

// Where a symbol or a constant is, and how a relocation names it.
struct Place {
    u32 section;  // 0: not in this object
    u32 value;    // its offset there
    u32 row;      // of the symbol table, plus one
    u32 bias;     // what to add when that row is not the symbol itself but its section
};
UC_ASSERT_PLAIN_DATA(Place);

struct SectionName {
    Str text;
    u32 string;  // in the string table (0: the name fits its field)
};
UC_ASSERT_PLAIN_DATA(SectionName);

enum AuxKind : u8 { AUX_NONE = 0, AUX_SECTION, AUX_FILE, AUX_WEAK_ROW, AUX_WEAK_SYMBOL };
struct SymbolRow {
    Str name;
    i32 section;
    u32 value;
    u32 aux;   // AUX_SECTION: the section; AUX_WEAK_*: the row or the module's symbol that stands in
    u16 type;
    u8 cls;
    u8 aux_kind;
};
UC_ASSERT_PLAIN_DATA(SymbolRow);

// An entry of llvm.global_ctors or llvm.global_dtors.
struct Structor {
    u32 priority;
    u32 order;
    u32 function;
    u32 key;
    i64 addend;
    u32 section, offset;
};
UC_ASSERT_PLAIN_DATA(Structor);

struct Writer {
    Module* m;
    const Codegen* cg;
    Arena* scratch;
    CoffError* error;
    bool failed;
    bool bigobj;

    Section* sections;
    u32 section_count, section_capacity;
    HashIndex section_index;  // the sections more than one symbol may go to
    Array<SectionName> names;
    HashIndex name_index;

    Place* places;           // by symbol
    u8* referenced;          // by symbol
    u32* import_rows;        // by symbol: the row of __imp_<name>, plus one
    Place* pool_places;      // by constant
    u32* extern_rows;        // by Codegen::externs: the row, plus one
    u32* comdat_keys;        // by comdat: the symbol it is named after
    u32* same_as;            // by symbol: the string literal that stands for it, 0 for none; null when none is looked for
    u32* aliases;            // the module's aliases, in its order
    u32 alias_count;
    Array<Structor> structors;
    DebugSymbols debug;
    Place* debug_places;     // by DebugSymbols::pieces: section and offset
    u32 debug_types, debug_hashes;  // sections; 0: none
    u32 drectve;             // the section
    Array<char> directives;
    u32 feat00;
    HashIndex label_index;
    u32 image_base;          // the symbol __ImageBase, when the module declares it

    SymbolRow* rows;         // one per symbol, without the auxiliary records
    u32 row_count, row_capacity;
    u32 record_count;        // the rows with their auxiliary records: the next row's number
    u32 string_size;
    Str source;              // the source file's name, without its folder
    Str unique;              // what makes the names of weak symbols' defaults differ between objects

    u8* file;
};
UC_ASSERT_PLAIN_DATA(Writer);

#if defined(__GNUC__) || defined(__clang__)
__attribute__((format(printf, 2, 3)))
#endif
void fail(Writer* w, const char* format, ...) {
    if (w->failed) return;
    w->failed = true;
    va_list args;
    va_start(args, format);
    vsnprintf(w->error->message, sizeof(w->error->message), format, args);
    va_end(args);
}

// A symbol's name for a message (cut to a length that leaves room for the rest).
struct NameText {
    char text[160];
};
NameText name_text(const Writer* w, u32 symbol) {
    NameText t = {};
    Str name = symbol_name(w->m, symbol);
    memcpy(t.text, name.data, min_of<u64>(name.len, sizeof(t.text) - 1));
    return t;
}

Str join(Arena* arena, Str a, Str b, Str c = {}, Str d = {}) {
    u64 len = a.len + b.len + c.len + d.len;
    char* p = push_array<char>(arena, len);
    u64 at = 0;
    const Str parts[4] = {a, b, c, d};
    for (const Str& s : parts) {
        if (s.len) memcpy(p + at, s.data, s.len);
        at += s.len;
    }
    return Str{p, len};
}

// ---- symbols, as the object names them ------------------------------------------------------------

bool is_local(u8 linkage) { return linkage == L_PRIVATE || linkage == L_INTERNAL; }
bool is_weak(u8 linkage) { return linkage == L_WEAK || linkage == L_WEAK_ODR || linkage == L_LINKONCE || linkage == L_LINKONCE_ODR; }

// Defined here, for the linker: not a declaration, nor a body that is only there to be inlined.
bool is_emitted(const Symbol& s) { return (s.flags & SF_DEFINED) && s.linkage != L_AVAILABLE_EXTERNALLY; }

// The name without LLVM's private prefix. (A leading \01 says "use the rest as it is".)
Str plain_name(Writer* w, u32 symbol) {
    const Symbol& s = w->m->symbols.data[symbol];
    Str name = strtab_get(&w->m->strings, s.name);
    if (s.flags & SF_NUMBERED) {
        // (@0 is __unnamed_1.)
        u64 number = 1;
        u64 scale = 1;
        for (u64 i = name.len; i-- > 0; scale *= 10) number += static_cast<u64>(name.data[i] - '0') * scale;
        char digits[20];
        u32 len = format_u64(digits, number);
        return join(w->scratch, str_lit("__unnamed_"), Str{digits, len});
    }
    if (name.len && name.data[0] == 1) return Str{name.data + 1, name.len - 1};
    if (!(s.flags & SF_VECTORCALL) || (name.len && name.data[0] == '?')) return name;
    // __vectorcall: "@@" and how many bytes of arguments there are, eight at least for each.
    const Type type = w->m->types.data[s.type];
    u64 bytes = 0;
    for (u64 k = 1; k < type.count; k++) bytes += align_up(type_size(w->m, w->m->type_members.data[type.elem + k]), 8);
    char suffix[24] = {'@', '@'};
    u32 len = 2 + format_u64(suffix + 2, bytes - 8 * u64{s.tls});
    return join(w->scratch, name, Str{suffix, len});
}

const ConstAddr& alias_target(const Writer* w, u32 alias) {
    const Module* m = w->m;
    return m->addrs.data[m->consts.data[m->symbols.data[alias].body].bits];
}

// The function or variable an alias stands for in the end, or the symbol itself.
u32 base_object(const Writer* w, u32 symbol) {
    for (u32 steps = 0; steps < 64 && w->m->symbols.data[symbol].kind == SYM_ALIAS; steps++) symbol = alias_target(w, symbol).symbol;
    return symbol;
}

bool is_function(const Writer* w, u32 symbol) {
    const Symbol& s = w->m->symbols.data[symbol];
    if (s.kind == SYM_ALIAS && w->m->types.data[s.type].kind == TY_FUNCTION) return true;
    return w->m->symbols.data[base_object(w, symbol)].kind == SYM_FUNCTION;
}

// ---- sections -------------------------------------------------------------------------------------

u32 name_id(Writer* w, Str text) {
    u64 hash = hash_str(text);
    u32 id = w->name_index.find(hash, [&](u32 i) { return str_eq(w->names.data[i].text, text); });
    if (id != HashIndex::kNone) return id;
    id = w->names.push(SectionName{text, 0});
    w->name_index.add(hash, id);
    return id;
}

u32 section_add(Writer* w, u32 name, u32 flags, u8 selection, u32 key) {
    UC_CHECK(w->section_count < w->section_capacity);
    Section* s = &w->sections[w->section_count];
    s->name = name;
    s->flags = flags;
    s->selection = selection;
    s->key = key;
    return w->section_count++;
}

// The section of that name that is not a COMDAT, or that goes with `key`: made by the first that asks,
// whose flags it keeps.
u32 section_shared(Writer* w, u32 name, u32 flags, u8 selection, u32 key) {
    u64 hash = hash_u64((u64{name} << 32 | key) ^ (u64{selection} << 60));
    u32 found = w->section_index.find(hash, [&](u32 i) {
        const Section& s = w->sections[i];
        return s.name == name && s.key == key && s.selection == selection;
    });
    if (found != HashIndex::kNone) return found;
    u32 made = section_add(w, name, flags, selection, key);
    w->section_index.add(hash, made);
    return made;
}

u32 section_plain(Writer* w, Str name, u32 flags) { return section_shared(w, name_id(w, name), flags, SEL_NONE, 0); }

// The section of a defined function or variable, called `name`.
u32 section_of(Writer* w, u32 symbol, Str name, u32 flags) {
    const Symbol& s = w->m->symbols.data[symbol];
    if (!s.comdat) return section_plain(w, name, flags);
    u32 key = w->comdat_keys[s.comdat];
    flags |= SCN_COMDAT;
    if (base_object(w, key) != symbol) return section_shared(w, name_id(w, name), flags, SEL_ASSOCIATIVE, key);
    static constexpr u8 selections[] = {SEL_ANY, SEL_EXACTMATCH, SEL_LARGEST, SEL_NODUPLICATES, SEL_SAMESIZE};
    return section_add(w, name_id(w, name), flags, selections[w->m->comdats.data[s.comdat].kind], key);
}

// Takes `size` bytes at the end of a section; returns their offset.
u32 section_take(Writer* w, u32 section, u32 align_log2, u64 size) {
    Section* s = &w->sections[section];
    if (align_log2 > MAX_ALIGN_LOG2) fail(w, "an alignment above 8192 bytes");
    u64 at = align_up(s->size, u64{1} << align_log2);
    if (at + size > 0xFFFFFFFFull) {
        fail(w, "a section of 4 GB or more");
        return 0;
    }
    s->size = static_cast<u32>(at + size);
    if (align_log2 > s->align_log2) s->align_log2 = static_cast<u8>(align_log2);
    return static_cast<u32>(at);
}

// ---- 1. place -------------------------------------------------------------------------------------

// A number in a name as MSVC writes it: 1 to 10 as a digit, others in hexadecimal with the letters A to P, and '@'.
u32 name_number(char* out, u32 value) {
    if (value >= 1 && value <= 10) {
        out[0] = static_cast<char>('0' + value - 1);
        return 1;
    }
    u32 at = 0;
    u32 shift = 28;
    while (shift != 0 && !(value >> shift)) shift -= 4;
    for (;; shift -= 4) {
        out[at++] = static_cast<char>('A' + (value >> shift & 15));
        if (shift == 0) break;
    }
    out[at++] = '@';
    return at;
}

constexpr u32 STRING_NAME_MAX = 5 + 1 + 9 + 9 + 64 * 4 + 1;

// The name clang and MSVC give a string literal, by which the linker keeps one of all the equal ones: "??_C@_", 1 for two-byte
// characters, the size, a checksum of the bytes and the first 32 characters.
Str string_name(const u8* bytes, u32 size, u32 unit, char* out) {
    const bool wide = unit == 2;
    memcpy(out, "??_C@_", 6);
    u32 at = 6;
    out[at++] = wide ? '1' : '0';
    at += name_number(out + at, size);
    at += name_number(out + at, crc_of(bytes, size, 0xFFFFFFFFu));
    for (u32 i = 0; i < min_of(size, wide ? 64u : 32u); i++) {
        const u8 c = bytes[wide ? i ^ 1 : i];
        const u8 letter = c & 0x7F;
        const bool is_letter = (letter >= 'a' && letter <= 'z') || (letter >= 'A' && letter <= 'Z');
        static const char special[] = ",/\\:. \n\t'-";
        const void* found = c ? memchr(special, c, sizeof(special) - 1) : nullptr;
        if ((c < 0x80 && is_letter) || (c >= '0' && c <= '9') || c == '_' || c == '$') {
            out[at++] = static_cast<char>(c);
        } else if (is_letter) {
            out[at++] = '?';
            out[at++] = static_cast<char>(letter);
        } else if (found) {
            out[at++] = '?';
            out[at++] = static_cast<char>('0' + (static_cast<const char*>(found) - special));
        } else {
            out[at++] = '?';
            out[at++] = '$';
            out[at++] = static_cast<char>('A' + (c >> 4));
            out[at++] = static_cast<char>('A' + (c & 15));
        }
    }
    out[at++] = '@';
    return Str{out, at};
}

// A private constant that is an array of characters, nothing more: it gets the name every object gives it, and is then a
// COMDAT the linker keeps one of. False if it is something else. Where the module has the same literal already, this one is not
// defined any more, and what refers to it refers to `*same`.
bool share_string(Module* m, u32 symbol, u32* same) {
    Symbol* s = &m->symbols.data[symbol];
    const Variable& v = m->variables.data[s->body];
    if (s->linkage != L_PRIVATE || !(s->flags & SF_CONSTANT) || !(s->flags & SF_UNNAMED_ADDR) || s->tls || v.reloc_count || !v.size || v.size > 0xFFFFFFFFull) return false;
    const Type type = m->types.data[s->type];
    if (type.kind != TY_ARRAY) return false;
    const u64 unit = type_size(m, type.elem);
    if (m->types.data[type.elem].kind != TY_INT || (unit != 1 && unit != 2 && unit != 4) || (s->align_log2_plus1 && (1ull << (s->align_log2_plus1 - 1)) > unit)) return false;
    static constexpr u8 zeros[8] = {};
    if (v.zero && v.size > sizeof(zeros)) return false;
    char text[STRING_NAME_MAX];
    const StrId name = strtab_intern(&m->strings, string_name(v.zero ? zeros : m->data.data + v.data, static_cast<u32>(v.size), static_cast<u32>(unit), text));
    if (name.value >= m->symbol_of_name.count) {
        const u32 old = m->symbol_of_name.count;
        const u32 grown = max_of(name.value + 1, old * 2);
        memset(m->symbol_of_name.push_n(grown - old), 0, u64{grown - old} * sizeof(u32));
    }
    if (const u32 first = m->symbol_of_name.data[name.value]) {
        const Symbol& one = m->symbols.data[first];
        if (one.kind != SYM_VARIABLE || !is_emitted(one) || !one.comdat || m->comdats.data[one.comdat].kind != COMDAT_ANY) return false;
        const Variable& other = m->variables.data[one.body];
        // (Two literals may have one checksum, and the characters in the name are the first ones.)
        if (other.size != v.size || other.reloc_count || other.zero != v.zero || (!v.zero && memcmp(m->data.data + other.data, m->data.data + v.data, v.size))) return false;
        *same = first;
        s->flags &= static_cast<u8>(~SF_DEFINED);
        return true;
    }
    m->symbol_of_name.data[name.value] = symbol;
    s->name = name;
    s->linkage = L_LINKONCE_ODR;
    s->flags &= static_cast<u8>(~SF_NUMBERED);
    return true;
}

// Puts what the options ask for in COMDATs named after the one symbol in each: from there on it is placed, unwound and
// described to debuggers as every COMDAT is. No other object may have one of that name, but for string literals.
// `same_as`, by symbol: for a literal the module has twice, the one that is kept.
void sections_of_their_own(Module* m, CoffOptions options, u32* same_as, Arena* scratch) {
    // (A distance between two variables is a number of the object only if both are in one section.)
    u8* together = push_array_zero<u8>(scratch, m->symbols.count);
    for (const RareReloc& r : m->rare_relocs) {
        if (!r.addr.minus || !is_emitted(m->symbols.data[r.addr.minus])) continue;
        together[r.addr.minus] = 1;
        together[r.addr.symbol] = 1;
    }
    const u32 count = m->symbols.count;
    for (u32 i = 1; i < count; i++) {
        Symbol* s = &m->symbols.data[i];
        if (s->comdat || s->section || !s->name.value || together[i] || !is_emitted(*s)) continue;
        if (s->linkage != L_EXTERNAL && s->linkage != L_INTERNAL && s->linkage != L_PRIVATE) continue;
        u8 kind = COMDAT_NODEDUPLICATE;
        if (s->kind == SYM_FUNCTION) {
            if (!options.function_sections) continue;
        } else if (s->kind == SYM_VARIABLE) {
            // (One with attributes may be in the section a #pragma chose: see place_variables.)
            if (!options.data_sections || s->attrs) continue;
            if (share_string(m, i, &same_as[i])) kind = COMDAT_ANY;
            if (same_as[i]) continue;
        } else {
            continue;
        }
        Comdat own = {};
        own.name = s->name;
        own.kind = kind;
        s->comdat = m->comdats.push(own);
    }
}

// The symbols that comdats are named after.
void find_comdat_keys(Writer* w) {
    const Module* m = w->m;
    w->comdat_keys = push_array_zero<u32>(w->scratch, m->comdats.count);
    // (Only for comdats that something is in: a module may list one it does not use.)
    for (u32 i = 1; i < m->symbols.count && !w->failed; i++) {
        const Symbol& s = m->symbols.data[i];
        if (!s.comdat || w->comdat_keys[s.comdat] || !is_emitted(s)) continue;
        u32 name = m->comdats.data[s.comdat].name.value;
        u32 key = name < m->symbol_of_name.count ? m->symbol_of_name.data[name] : 0;
        u32 object = key ? base_object(w, key) : 0;
        if (!object || m->symbols.data[object].comdat != s.comdat || !is_emitted(m->symbols.data[object])) {
            fail(w, "the comdat of %s is not named after a symbol that is in it", name_text(w, i).text);
        } else if (m->symbols.data[key].linkage == L_PRIVATE && m->comdats.data[s.comdat].kind != COMDAT_NODEDUPLICATE) {
            fail(w, "a comdat named after a private symbol, %s", name_text(w, key).text);
        } else if (key != object && is_weak(m->symbols.data[key].linkage)) {
            fail(w, "a comdat named after a weak alias, %s", name_text(w, key).text);
        }
        w->comdat_keys[s.comdat] = key;
    }
}

// Whether a constant gets a section and a name of its own, which the linker merges between objects.
bool pool_is_shared(const PoolConst& c) {
    return !c.reloc_count && (c.size == 4 || c.size == 8 || c.size == 16 || c.size == 32) && (1u << c.align_log2) <= c.size;
}

void place_pool(Writer* w) {
    const Codegen* cg = w->cg;
    if (!cg->pool.count) return;
    u32 rdata = name_id(w, str_lit(".rdata"));
    for (u32 i = 0; i < cg->pool.count; i++) {
        const PoolConst& c = cg->pool.data[i];
        u32 section = 0;
        u32 align = c.align_log2;
        if (pool_is_shared(c)) {
            section = section_add(w, rdata, FLAGS_RDATA | SCN_COMDAT, SEL_ANY, 0);
            w->sections[section].pool = i + 1;
            while ((1u << align) < c.size) align++;
        } else {
            section = section_shared(w, rdata, FLAGS_RDATA, SEL_NONE, 0);
        }
        w->pool_places[i].section = section;
        w->pool_places[i].value = section_take(w, section, align, c.size);
    }
}

// (Every function starts at a multiple of 16, as LLVM aligns them when it does not optimize for size.)
constexpr u32 FUNCTION_ALIGN_LOG2 = 4;

void place_functions(Writer* w) {
    const Module* m = w->m;
    for (const FunctionCode& f : w->cg->functions) {
        u32 symbol = m->functions.data[f.function].symbol;
        const Symbol& s = m->symbols.data[symbol];
        if (!is_emitted(s)) continue;
        u32 section = s.section || s.comdat ? section_of(w, symbol, s.section ? strtab_get(&m->strings, s.section) : str_lit(".text"), FLAGS_TEXT) : u32{S_TEXT};
        u32 align = s.align_log2_plus1 ? s.align_log2_plus1 - 1u : FUNCTION_ALIGN_LOG2;
        // (In a section of its own choosing a function gets exactly what it asks for, as variables do.)
        if (!s.section) align = max_of(align, FUNCTION_ALIGN_LOG2);
        w->places[symbol].section = section;
        w->places[symbol].value = section_take(w, section, align, f.code_size);
    }
}

// What debuggers read, last: the module's own section, and one that goes with each COMDAT of code. Each
// starts with four bytes that say what format it is.
void place_debug(Writer* w) {
    const Module* m = w->m;
    if (!m->compile_unit) return;
    codeview_symbols(m, w->cg, w->scratch, &w->debug);
    w->debug_places = push_array_zero<Place>(w->scratch, w->debug.pieces.count);
    u32 name = name_id(w, str_lit(".debug$S"));
    for (u32 i = 0; i < w->debug.pieces.count; i++) {
        const DebugPiece& piece = w->debug.pieces.data[i];
        const Section& code = w->sections[piece.symbol ? w->places[piece.symbol].section : 0];
        u32 section = code.selection ? section_shared(w, name, FLAGS_DEBUG | SCN_COMDAT, SEL_ASSOCIATIVE, code.key)
                                     : section_shared(w, name, FLAGS_DEBUG, SEL_NONE, 0);
        if (!w->sections[section].size) section_take(w, section, 2, 4);
        w->debug_places[i].section = section;
        w->debug_places[i].value = section_take(w, section, 2, piece.size);
        w->sections[section].reloc_count += 2 * piece.reloc_count;
    }
    w->debug_types = section_shared(w, name_id(w, str_lit(".debug$T")), FLAGS_DEBUG, SEL_NONE, 0);
    section_take(w, w->debug_types, 2, 4 + w->debug.types.len);
    if (w->debug.hashes.len) {
        w->debug_hashes = section_shared(w, name_id(w, str_lit(".debug$H")), FLAGS_DEBUG, SEL_NONE, 0);
        section_take(w, w->debug_hashes, 2, 8 + w->debug.hashes.len);
    }
}

u32 unwind_size(const CodePart& p) {
    u32 size = 4 + 2 * ((p.unwind_count + 1u) & ~1u);
    return p.handler == PART_PLAIN ? size : p.handler == PART_TABLE ? size + 8 : size + 4;
}

// Unwind entries go to .xdata and .pdata; those of a COMDAT section to a pair of their own that the
// linker keeps or drops with it, and those of another named section to a pair of their own too.
void place_unwind(Writer* w) {
    const Module* m = w->m;
    for (const FunctionCode& f : w->cg->functions) {
        u32 text = w->places[m->functions.data[f.function].symbol].section;
        if (!f.part_count || !text) continue;
        Section* code = &w->sections[text];
        if (!code->xdata) {
            u32 xdata = name_id(w, str_lit(".xdata"));
            u32 pdata = name_id(w, str_lit(".pdata"));
            if (text == S_TEXT) {
                // (Variables may be in .xdata too: what is thrown is described there.)
                code->xdata = section_shared(w, xdata, FLAGS_RDATA, SEL_NONE, 0);
                code->pdata = section_shared(w, pdata, FLAGS_RDATA, SEL_NONE, 0);
            } else {
                u8 selection = code->selection ? SEL_ASSOCIATIVE : SEL_NONE;
                u32 flags = FLAGS_RDATA | (code->selection ? u32{SCN_COMDAT} : 0u);
                code->xdata = section_add(w, xdata, flags, selection, code->key);
                code->pdata = section_add(w, pdata, flags, selection, code->key);
            }
        }
        u32 size = 4 * f.eh_word_count, relocs = f.eh_reloc_count;
        for (u32 k = 0; k < f.part_count; k++) {
            const CodePart& part = w->cg->parts.data[f.first_part + k];
            size += unwind_size(part);
            relocs += part.handler;  // (as many as its number says)
        }
        section_take(w, code->xdata, 2, size);
        section_take(w, code->pdata, 2, 12 * f.part_count);
        w->sections[code->xdata].reloc_count += relocs;
        w->sections[code->pdata].reloc_count += 3 * f.part_count;
    }
}

// log2 of the alignment LLVM prefers for a type: a struct gets at least 8 bytes.
u32 preferred_align_log2(Module* m, TypeId t) {
    while (m->types.data[t].kind == TY_ARRAY) t = m->types.data[t].elem;
    u32 align = type_get(m, t).align_log2;
    return m->types.data[t].kind == TY_STRUCT ? max_of(align, 3u) : align;
}

u32 variable_align_log2(Module* m, const Symbol& s, u64 size) {
    u32 preferred = preferred_align_log2(m, s.type);
    if (s.align_log2_plus1) {
        u32 given = s.align_log2_plus1 - 1u;
        // (In a section of its own choosing a variable gets exactly what it asks for.)
        if (s.section || given >= preferred) return given;
        return max_of<u32>(given, type_get(m, s.type).align_log2);
    }
    return size > 16 ? max_of(preferred, 4u) : preferred;
}

bool all_zero(const Module* m, const Variable& v) {
    if (v.zero) return true;
    if (v.reloc_count) return false;
    const u8* p = m->data.data + v.data;
    for (u64 i = 0; i < v.size; i++) {
        if (p[i]) return false;
    }
    return true;
}

// The entries of llvm.global_ctors or llvm.global_dtors: { i32 priority, ptr function, ptr key }.
void place_structors(Writer* w, const Variable& v, const Symbol& s, bool constructors) {
    Module* m = w->m;
    if (v.zero || !v.size) return;
    TypeId element = m->types.data[s.type].elem;
    u64 stride = type_size(m, element);
    u32 first = w->structors.count;
    const Reloc* r = m->relocs.data + v.first_reloc;
    const Reloc* end = r + v.reloc_count;
    for (u64 at = 0; at < v.size; at += stride) {
        Structor entry = {};
        memcpy(&entry.priority, m->data.data + v.data + at, 4);
        entry.priority = min_of(entry.priority, 65535u);
        entry.order = w->structors.count;
        for (; r < end && r->offset < at + stride; r++) {
            if (r->symbol & RELOC_RARE) {
                fail(w, "an initializer that is not a function");
                return;
            }
            if (r->offset < at + 16) {
                entry.function = r->symbol;
                entry.addend = r->addend;
            } else {
                entry.key = r->symbol;
            }
        }
        if (!entry.function) break;  // (a null function ends the list)
        w->structors.push(entry);
    }
    std::sort(w->structors.data + first, w->structors.data + w->structors.count, [](const Structor& a, const Structor& b) {
        return a.priority != b.priority ? a.priority < b.priority : a.order < b.order;
    });
    u32 kept = first;
    for (u32 i = first; i < w->structors.count; i++) {
        Structor entry = w->structors.data[i];
        // (The object that defines the variable initializes it.)
        if (entry.key && !is_emitted(m->symbols.data[entry.key])) continue;
        Str name = constructors ? str_lit(".CRT$XCU") : str_lit(".CRT$XTX");
        if (entry.priority != 65535) {
            // The linker sorts these sections by name. 200 and 400 are what `#pragma init_seg` gives
            // for `compiler` and `lib`, whose names are fixed.
            u32 p = entry.priority;
            char letter = p < 200 ? 'A' : p < 400 ? 'C' : p == 400 ? 'L' : 'T';
            char text[16] = {'.', 'C', 'R', 'T', '$', 'X', constructors ? 'C' : 'T', letter};
            u32 len = 8;
            if (p != 200 && p != 400) {
                for (u32 k = 0, d = 10000; k < 5; k++, d /= 10) text[len++] = static_cast<char>('0' + p / d % 10);
            }
            name = push_str(w->scratch, Str{text, len});
        }
        entry.section = section_shared(w, name_id(w, name), FLAGS_RDATA | (entry.key ? u32{SCN_COMDAT} : 0u), entry.key ? SEL_ASSOCIATIVE : SEL_NONE, entry.key);
        entry.offset = section_take(w, entry.section, 3, 8);
        w->structors.data[kept++] = entry;
    }
    w->structors.truncate(kept);
}

// Variables LLVM gives a meaning of its own; true when `s` is one, and not data.
bool place_special(Writer* w, const Variable& v, const Symbol& s) {
    Str section = strtab_get(&w->m->strings, s.section);
    if (str_eq(section, str_lit("llvm.metadata"))) return true;
    if (s.linkage != L_APPENDING) return false;
    Str name = strtab_get(&w->m->strings, s.name);
    if (str_eq(name, str_lit("llvm.global_ctors"))) {
        place_structors(w, v, s, true);
    } else if (str_eq(name, str_lit("llvm.global_dtors"))) {
        place_structors(w, v, s, false);
    } else if (!str_eq(name, str_lit("llvm.used")) && !str_eq(name, str_lit("llvm.compiler.used"))) {
        fail(w, "a variable with appending linkage that LLVM does not know");
    }
    return true;
}

// The section `#pragma clang section` gives variables of the kind that `attribute` names, or none.
// `group`: the variable's attributes, "#n".
Str pragma_section(const Module* m, Str group, const char* attribute) {
    u32 number = 0;
    for (u64 i = 1; i < group.len; i++) number = number * 10 + static_cast<u32>(group.data[i] - '0');
    if (number >= m->attr_groups.count) return Str{};
    Str text = m->attr_groups.data[number];
    u64 len = strlen(attribute);
    for (u64 i = 0; i + len <= text.len; i++) {
        if (memcmp(text.data + i, attribute, len) != 0) continue;
        u64 end = i + len;
        while (end < text.len && text.data[end] != '"') end++;
        return Str{text.data + i + len, end - i - len};
    }
    return Str{};
}

void place_variables(Writer* w) {
    Module* m = w->m;
    for (u32 i = 1; i < m->variables.count && !w->failed; i++) {
        const Variable& v = m->variables.data[i];
        const Symbol& s = m->symbols.data[v.symbol];
        if (!is_emitted(s) || ((s.section || s.linkage == L_APPENDING) && place_special(w, v, s))) continue;
        Place* place = &w->places[v.symbol];
        u64 size = v.size;
        u32 align = variable_align_log2(m, s, size);
        if (s.linkage == L_COMMON) {
            // The linker makes room for it: the symbol's value is the size, and there is no section.
            if (align > 5) fail(w, "the common symbol %s, aligned to more than 32 bytes", name_text(w, v.symbol).text);
            size = max_of(max_of<u64>(size, 1), u64{1} << align);
            if (size > 0xFFFFFFFFull) fail(w, "a common symbol of 4 GB or more");
            place->value = static_cast<u32>(size);
            continue;
        }
        bool constant = (s.flags & SF_CONSTANT) != 0;
        bool in_bss = !constant && !s.tls && !s.section && all_zero(m, v);
        Str chosen = {};
        if (s.attrs && !s.tls) [[unlikely]] {
            const char* attribute = in_bss ? "\"bss-section\"=\"" : !constant ? "\"data-section\"=\"" : v.reloc_count ? "\"relro-section\"=\"" : "\"rodata-section\"=\"";
            chosen = pragma_section(m, strtab_get(&m->strings, StrId{s.attrs}), attribute);
        }
        if (chosen.len) [[unlikely]] {
            place->section = section_of(w, v.symbol, chosen, in_bss ? FLAGS_BSS : constant ? FLAGS_RDATA : FLAGS_DATA);
        } else if (in_bss && !s.comdat) {
            place->section = S_BSS;
            if (is_local(s.linkage) && !size) size = 1;
        } else if (!constant && !s.tls && !s.section && !s.comdat) {
            place->section = S_DATA;
        } else {
            Str name = s.section ? strtab_get(&m->strings, s.section) : in_bss ? str_lit(".bss") : s.tls ? str_lit(".tls$") : constant ? str_lit(".rdata") : str_lit(".data");
            place->section = section_of(w, v.symbol, name, in_bss ? FLAGS_BSS : constant && !s.tls ? FLAGS_RDATA : FLAGS_DATA);
        }
        place->value = section_take(w, place->section, align, size);
    }
}

void place_aliases(Writer* w) {
    const Module* m = w->m;
    for (u32 i = 1; i < m->symbols.count; i++) w->alias_count += m->symbols.data[i].kind == SYM_ALIAS;
    if (!w->alias_count) return;
    w->aliases = push_array<u32>(w->scratch, w->alias_count);
    u32 n = 0;
    for (u32 i = 1; i < m->symbols.count; i++) {
        if (m->symbols.data[i].kind == SYM_ALIAS) w->aliases[n++] = i;
    }
    // (A constant was made for each as it was read, so these are in the module's order.)
    std::sort(w->aliases, w->aliases + n, [m](u32 a, u32 b) { return m->symbols.data[a].body < m->symbols.data[b].body; });
    for (u32 k = 0; k < n; k++) {
        u32 symbol = w->aliases[k];
        i64 addend = 0;
        u32 at = symbol;
        for (u32 steps = 0; steps < 64 && m->symbols.data[at].kind == SYM_ALIAS; steps++) {
            addend += alias_target(w, at).addend;
            at = alias_target(w, at).symbol;
        }
        const Place& target = w->places[at];
        if (!target.section) {
            fail(w, "%s is an alias of something this object does not define", name_text(w, symbol).text);
            return;
        }
        w->places[symbol].section = target.section;
        w->places[symbol].value = static_cast<u32>(target.value + addend);
    }
}

// ---- directives and flags -------------------------------------------------------------------------

void directive_append(Writer* w, Str s) { w->directives.append(s.data, static_cast<u32>(s.len)); }

void directive_symbol(Writer* w, Str option, u32 symbol, Str after) {
    const Symbol& s = w->m->symbols.data[symbol];
    Str raw = strtab_get(&w->m->strings, s.name);
    bool quotes = false;
    for (u64 i = 0; i < raw.len && !(s.flags & SF_NUMBERED); i++) {
        char c = raw.data[i];
        bool plain = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '@' || c == '#';
        if (!plain) quotes = true;
    }
    directive_append(w, option);
    if (quotes) w->directives.push('"');
    directive_append(w, plain_name(w, symbol));
    if (quotes) w->directives.push('"');
    directive_append(w, after);
}

int hex_value(char c) { return c >= '0' && c <= '9' ? c - '0' : c >= 'a' && c <= 'f' ? c - 'a' + 10 : c >= 'A' && c <= 'F' ? c - 'A' + 10 : -1; }

// The text of a quoted string in LLVM IR: \\ and \xx (hexadecimal) stand for a byte.
Str unescape(Arena* arena, Str raw) {
    char* text = push_array<char>(arena, raw.len);
    u64 len = 0;
    for (u64 i = 0; i < raw.len; i++) {
        char c = raw.data[i];
        if (c == '\\' && i + 2 < raw.len && hex_value(raw.data[i + 1]) >= 0 && hex_value(raw.data[i + 2]) >= 0) {
            c = static_cast<char>(hex_value(raw.data[i + 1]) * 16 + hex_value(raw.data[i + 2]));
            i += 2;
        } else if (c == '\\' && i + 1 < raw.len && raw.data[i + 1] == '\\') {
            i++;
        }
        text[len++] = c;
    }
    return Str{text, len};
}

// Appends the strings of a metadata node (`!5 = !{!"/a", !"/b"}`), a space before each.
void directive_node(Writer* w, Str line) {
    for (u64 i = 0; i < line.len; i++) {
        if (line.data[i] != '"') continue;
        u64 start = ++i;
        while (i < line.len && line.data[i] != '"') i++;
        w->directives.push(' ');
        directive_append(w, unescape(w->scratch, Str{line.data + start, i - start}));
    }
}

bool starts_with(Str s, Str prefix) { return s.len >= prefix.len && memcmp(s.data, prefix.data, prefix.len) == 0; }
bool contains(Str s, Str part) {
    for (u64 i = 0; i + part.len <= s.len; i++) {
        if (memcmp(s.data + i, part.data, part.len) == 0) return true;
    }
    return false;
}

// Appends every node that a named list (`!llvm.linker.options = !{!0, !5}`) names.
void directive_options(Writer* w, Str list) {
    const Module* m = w->m;
    for (u64 i = 1; i + 1 < list.len; i++) {
        if (list.data[i] != '!' || list.data[i + 1] < '0' || list.data[i + 1] > '9') continue;
        u64 end = i + 1;
        while (end < list.len && list.data[end] >= '0' && list.data[end] <= '9') end++;
        Str node = {list.data + i, end - i};
        for (const Str& line : m->passthrough) {
            if (starts_with(line, node) && line.len > node.len && (line.data[node.len] == ' ' || line.data[node.len] == '=')) directive_node(w, line);
        }
        i = end - 1;
    }
}

// What the lines the reader keeps as text ask of the object: linker options, flags of the module.
void read_module_lines(Writer* w) {
    const Module* m = w->m;
    for (const Str& group : m->attr_groups) {
        if (contains(group, str_lit("\"implicit-section-name\""))) fail(w, "the section of a function by an attribute");
    }
    for (const Str& line : m->passthrough) {
        if (starts_with(line, str_lit("module asm"))) {
            if (!contains(line, str_lit("\"\""))) fail(w, "assembly at the top of the module");
        } else if (starts_with(line, str_lit("!llvm.linker.options"))) {
            directive_options(w, line);
        } else if (line.len > 1 && line.data[1] >= '0' && line.data[1] <= '9') {
            if (contains(line, str_lit("!\"cfguard\"")) || contains(line, str_lit("!\"ehcontguard\""))) fail(w, "control flow guard tables");
            if (contains(line, str_lit("!\"ms-kernel\""))) w->feat00 |= 0x40000000;
        }
    }
}

void make_directives(Writer* w) {
    const Module* m = w->m;
    // Exported functions, variables, aliases, in the module's order.
    for (u32 i = 1; i < m->functions.count; i++) {
        const Symbol& s = m->symbols.data[m->functions.data[i].symbol];
        if (s.dll == DLL_EXPORT && is_emitted(s)) directive_symbol(w, str_lit(" /EXPORT:"), m->functions.data[i].symbol, Str{});
    }
    u32 used = 0;
    for (u32 i = 1; i < m->variables.count; i++) {
        const Symbol& s = m->symbols.data[m->variables.data[i].symbol];
        if (s.dll == DLL_EXPORT && is_emitted(s)) directive_symbol(w, str_lit(" /EXPORT:"), m->variables.data[i].symbol, str_lit(",DATA"));
        if (s.linkage == L_APPENDING && str_eq(strtab_get(&m->strings, s.name), str_lit("llvm.used"))) used = i;
    }
    for (u32 i = 0; i < w->alias_count; i++) {
        const Symbol& s = m->symbols.data[w->aliases[i]];
        if (s.dll != DLL_EXPORT) continue;
        directive_symbol(w, str_lit(" /EXPORT:"), w->aliases[i], m->types.data[s.type].kind == TY_FUNCTION ? Str{} : str_lit(",DATA"));
    }
    if (used) {
        const Variable& v = m->variables.data[used];
        for (u32 i = 0; i < v.reloc_count; i++) {
            const Reloc& r = m->relocs.data[v.first_reloc + i];
            if ((r.symbol & RELOC_RARE) || is_local(m->symbols.data[r.symbol].linkage)) continue;
            directive_symbol(w, str_lit(" /INCLUDE:"), r.symbol, Str{});
        }
    }
    if (!w->directives.count) return;
    w->drectve = section_plain(w, str_lit(".drectve"), FLAGS_DRECTVE);
    section_take(w, w->drectve, 0, w->directives.count);
}

// Whether a function computes with floating-point values: the object then asks for the part of the C
// runtime that prints and scans them, by naming _fltused.
bool uses_floating_point(const Module* m) {
    auto fp = [m](TypeId t) {
        if (t < T_FIXED_COUNT) return t == T_FLOAT || t == T_DOUBLE || t == T_HALF;
        if (m->types.data[t].kind == TY_VECTOR) t = m->types.data[t].elem;
        return t == T_FLOAT || t == T_DOUBLE || t == T_HALF || m->types.data[t].kind == TY_X86_FP80;
    };
    for (u32 fi = 1; fi < m->functions.count; fi++) {
        const Function& f = m->functions.data[fi];
        const u32* extra = function_extra(m, &f);
        for (const Inst& inst : function_insts(m, &f)) {
            switch (inst.op) {
                case OP_ARG: case OP_BR: case OP_CONDBR: case OP_SWITCH: case OP_INDIRECTBR: case OP_UNREACHABLE: case OP_CATCHSWITCH:
                case OP_CATCHRET: case OP_CLEANUPRET: case OP_CATCHPAD: case OP_CLEANUPPAD: case OP_ALLOCA: case OP_PTRADD: case OP_GEP:
                case OP_FENCE: case OP_NONE:
                    // (An argument counts where it is used.)
                    break;
                case OP_CALL: case OP_INVOKE: {
                    if (fp(inst.type)) return true;
                    const u32* x = extra + inst.a;
                    CallWords call = {};
                    memcpy(&call, x, sizeof(call));
                    for (u32 i = 0; i < call.arg_count; i++) {
                        if (fp(x[CALL_WORDS + i * CALL_ARG_WORDS + 1])) return true;
                    }
                    break;
                }
                case OP_INSERTVALUE:
                    if (fp(extra[inst.a + 2])) return true;
                    break;
                default:
                    if (fp(inst.type)) return true;
                    if (inst.op >= OP_TRUNC && inst.op <= OP_BITCAST && fp(inst.b)) return true;
                    break;
            }
        }
    }
    return false;
}

// ---- 2. count -------------------------------------------------------------------------------------

// The offset of a block in its section. Fails when the code generator left no label for it.
u32 block_value(Writer* w, u32 function, u32 block) {
    const Array<BlockLabel>& labels = w->cg->labels;
    if (!w->label_index.arena) {
        w->label_index.init(w->scratch, labels.count);
        for (u32 i = 0; i < labels.count; i++) w->label_index.add(hash_u64(u64{labels.data[i].symbol} << 32 | labels.data[i].block), i);
    }
    // (The IR's index is the block's plus one.)
    u32 found = w->label_index.find(hash_u64(u64{function} << 32 | (block - 1)), [&](u32 i) {
        return labels.data[i].symbol == function && labels.data[i].block == block - 1;
    });
    if (found == HashIndex::kNone) {
        fail(w, "the address of a block of %s that has no label", name_text(w, function).text);
        return 0;
    }
    return w->places[function].value + labels.data[found].offset;
}

// How an address with arithmetic is written into the `size` bytes at `offset` of `section`.
struct Patch {
    u16 type;      // REL_*, or 0: `value` is all there is to write
    bool symbol;   // the target is a symbol; else a place in `target_section`
    u32 target;    // the symbol, or the section
    i64 value;
};

// `bias` of the target is not in `value` yet: rows are not known when this runs first.
Patch patch_of(Writer* w, const ConstAddr& a, u32 size, u32 section, u32 offset) {
    const Module* m = w->m;
    Patch p = {};
    p.value = a.addend;
    if (!a.symbol) {
        fail(w, "a number minus an address, in a variable");
        return p;
    }
    const Place& target = w->places[a.symbol];
    u32 target_section = target.section;
    u32 target_value = target.value;
    if (a.block) {
        target_value = block_value(w, a.symbol, a.block);
        p.target = target_section;
        p.value += target_value;
        if (!target_section) fail(w, "the address of a block of a function that is not in this object");
    } else {
        p.symbol = true;
        p.target = a.symbol;
    }
    if (!a.minus) {
        if (size == 8) p.type = REL_ADDR64;
        if (size == 4) p.type = REL_ADDR32;
        if (!p.type) fail(w, "an address in %u bytes", size);
        return p;
    }
    if (a.minus == w->image_base && !a.minus_block) {
        p.type = REL_ADDR32NB;
        if (size != 4) fail(w, "an address relative to the image in %u bytes", size);
        return p;
    }
    const Place& minus = w->places[a.minus];
    u32 minus_value = a.minus_block ? block_value(w, a.minus, a.minus_block) : minus.value;
    if (!minus.section) {
        fail(w, "an address minus that of %s, which this object does not define", name_text(w, a.minus).text);
        return p;
    }
    // Known now when both are in one section, unless the linker may put another function in place of the
    // one named here (incremental linking, or a weak symbol).
    bool replaceable = !a.block && (is_function(w, a.symbol) || (is_weak(m->symbols.data[a.symbol].linkage) && !m->symbols.data[a.symbol].comdat));
    if (target_section == minus.section && !replaceable) {
        p.value = a.addend + target_value - minus_value;
        return p;
    }
    if (minus.section != section || size != 4) {
        fail(w, "the distance between %s and a symbol in another section", name_text(w, a.minus).text);
        return p;
    }
    p.type = REL_REL32;
    p.value += i64{offset} + 4 - minus_value;
    return p;
}

void count_references(Writer* w) {
    const Module* m = w->m;
    const Codegen* cg = w->cg;
    for (u32 i = 1; i < m->variables.count && !w->failed; i++) {
        const Variable& v = m->variables.data[i];
        const Place& place = w->places[v.symbol];
        if (!v.reloc_count || !place.section) continue;
        u32 count = v.reloc_count;
        for (const Reloc *r = m->relocs.data + v.first_reloc, *end = r + v.reloc_count; r < end; r++) {
            if (!(r->symbol & RELOC_RARE)) {
                w->referenced[r->symbol] = 1;
                continue;
            }
            const RareReloc& rare = m->rare_relocs.data[r->symbol & ~RELOC_RARE];
            Patch p = patch_of(w, rare.addr, rare.size, place.section, place.value + r->offset);
            if (!p.type) count--;
            if (p.type && p.symbol) w->referenced[p.target] = 1;
        }
        w->sections[place.section].reloc_count += count;
    }
    for (const Structor& s : w->structors) {
        w->sections[s.section].reloc_count++;
        w->referenced[s.function] = 1;
    }
    for (u32 i = 0; i < cg->pool.count; i++) w->sections[w->pool_places[i].section].reloc_count += cg->pool.data[i].reloc_count;
    for (const Reloc& r : cg->pool_relocs) {
        if (r.symbol & RELOC_RARE) {
            fail(w, "an address with arithmetic among the code's constants");
            return;
        }
        w->referenced[r.symbol] = 1;
    }
    for (const FunctionCode& f : cg->functions) {
        u32 section = w->places[m->functions.data[f.function].symbol].section;
        if (!section) continue;
        w->sections[section].reloc_count += f.reloc_count;
        for (const CodeReloc *r = cg->relocs.data + f.first_reloc, *end = r + f.reloc_count; r < end; r++) {
            u32 payload = ref_payload(r->ref);
            if (ref_kind(r->ref) == REF_SYMBOL) w->referenced[payload] = 1;
            if (ref_kind(r->ref) == REF_IMPORT) w->import_rows[payload] = 1;  // (its row is given in step 3)
        }
        if (f.personality) w->referenced[f.personality] = 1;
        for (const EhReloc *r = cg->eh_relocs.data + f.first_eh_reloc, *end = r + f.eh_reloc_count; r < end; r++) {
            if (r->base < EH_WORDS) w->referenced[r->base] = 1;
        }
    }
}

// ---- 3. name --------------------------------------------------------------------------------------

// Sections are numbered in the order they were made, but those that go with another come last: the
// linker cannot follow a reference to a section it has not seen.
void number_sections(Writer* w) {
    i32 next = 1;
    for (int associative = 0; associative < 2; associative++) {
        for (u32 i = 1; i < w->section_count; i++) {
            if ((w->sections[i].selection == SEL_ASSOCIATIVE) == (associative != 0)) w->sections[i].number = next++;
        }
    }
}

// Adds a row; returns its number in the symbol table.
u32 row_add(Writer* w, const SymbolRow& row, u32 aux_records) {
    UC_CHECK(w->row_count < w->row_capacity);
    w->rows[w->row_count++] = row;
    if (row.name.len > 8) w->string_size += static_cast<u32>(row.name.len) + 1;
    u32 number = w->record_count;
    w->record_count += 1 + aux_records;
    return number;
}

u32 row_undefined(Writer* w, Str name) {
    SymbolRow row = {};
    row.name = name;
    row.cls = CLASS_EXTERNAL;
    return row_add(w, row, 0);
}

// The name of the first symbol only this object should define.
void find_unique_name(Writer* w) {
    const Module* m = w->m;
    if (w->unique.data) return;
    w->unique = Str{"", 0};
    for (int comdats = 0; comdats < 2; comdats++) {
        for (u32 table = 0; table < 3; table++) {
            u32 count = table == 0 ? m->functions.count : table == 1 ? m->variables.count : w->alias_count;
            for (u32 i = table == 2 ? 0 : 1; i < count; i++) {
                u32 symbol = table == 0 ? m->functions.data[i].symbol : table == 1 ? m->variables.data[i].symbol : w->aliases[i];
                const Symbol& s = m->symbols.data[symbol];
                u32 section = w->places[symbol].section;
                if (!section || is_local(s.linkage) || (is_weak(s.linkage) && !s.comdat)) continue;
                if (!comdats && (w->sections[section].flags & SCN_COMDAT)) continue;
                w->unique = join(w->scratch, str_lit("."), plain_name(w, symbol));
                return;
            }
        }
    }
}

// A symbol another object may define too. Its row says nothing but the name; the record after it names
// the symbol to use when no other object has one: `definition`, in a row of its own.
u32 row_weak(Writer* w, Str name, const SymbolRow& definition) {
    find_unique_name(w);
    SymbolRow row = {};
    row.name = name;
    row.cls = CLASS_WEAK_EXTERNAL;
    row.aux_kind = AUX_WEAK_ROW;
    row.aux = w->record_count + 2;
    u32 number = row_add(w, row, 1);
    SymbolRow fallback = definition;
    fallback.name = join(w->scratch, str_lit(".weak."), name, str_lit(".default"), w->unique);
    row_add(w, fallback, 0);
    return number;
}

// The row of a symbol this object defines, or none for a private one that needs none.
void name_defined(Writer* w, u32 symbol) {
    const Module* m = w->m;
    const Symbol& s = m->symbols.data[symbol];
    Place* place = &w->places[symbol];
    if (place->row) return;
    bool function = is_function(w, symbol);
    if (s.linkage == L_PRIVATE && !function && w->comdat_keys[s.comdat] != symbol) return;
    SymbolRow row = {};
    row.name = plain_name(w, symbol);
    if (s.linkage == L_PRIVATE && function) row.name = join(w->scratch, str_lit(".L"), row.name);
    row.value = place->value;
    row.section = place->section ? w->sections[place->section].number : 0;  // (0 for a common symbol)
    row.cls = is_local(s.linkage) ? CLASS_STATIC : CLASS_EXTERNAL;
    row.type = function ? TYPE_FUNCTION : u16{0};
    // (In a COMDAT the linker already allows more than one.)
    if (!is_weak(s.linkage) || s.comdat) {
        place->row = 1 + row_add(w, row, 0);
        return;
    }
    if (s.kind == SYM_ALIAS) {
        const ConstAddr& target = alias_target(w, symbol);
        if (!target.addend && !is_local(m->symbols.data[target.symbol].linkage)) {
            row.section = 0;
            row.value = 0;
            row.type = 0;
            row.cls = CLASS_WEAK_EXTERNAL;
            row.aux_kind = AUX_WEAK_SYMBOL;
            row.aux = target.symbol;
            place->row = 1 + row_add(w, row, 1);
            return;
        }
    }
    place->row = 1 + row_weak(w, row.name, row);
}

// __real@3f800000, __xmm@...: the constant's bytes as one number in hexadecimal.
Str pool_name(Writer* w, const PoolConst& c) {
    Str prefix = c.size <= 8 ? str_lit("__real@") : c.size == 16 ? str_lit("__xmm@") : str_lit("__ymm@");
    char* p = push_array<char>(w->scratch, prefix.len + 2 * u64{c.size});
    memcpy(p, prefix.data, prefix.len);
    u64 at = prefix.len;
    for (u32 i = c.size; i-- > 0;) {
        u8 byte = w->cg->pool_data.data[c.data + i];
        p[at++] = "0123456789abcdef"[byte >> 4];
        p[at++] = "0123456789abcdef"[byte & 15];
    }
    return Str{p, at};
}

u32 source_records(const Writer* w) {
    u32 size = w->bigobj ? 20 : 18;
    return static_cast<u32>((w->source.len + size - 1) / size);
}

void name_symbols(Writer* w, bool floating_point) {
    const Module* m = w->m;
    const Codegen* cg = w->cg;
    w->string_size = 4;
    for (SectionName& name : w->names) {
        if (name.text.len <= 8) continue;
        name.string = w->string_size;
        w->string_size += static_cast<u32>(name.text.len) + 1;
    }

    SymbolRow file = {};
    file.name = str_lit(".file");
    file.section = SECTION_DEBUG;
    file.cls = CLASS_FILE;
    file.aux_kind = AUX_FILE;
    w->source = unescape(w->scratch, m->source_filename);
    for (u64 i = w->source.len; i > 0; i--) {
        if (w->source.data[i - 1] != '/' && w->source.data[i - 1] != '\\') continue;
        w->source = Str{w->source.data + i, w->source.len - i};
        break;
    }
    // (The number of records is one byte in the file.)
    w->source.len = min_of<u64>(w->source.len, 255 * 18);
    row_add(w, file, source_records(w));

    for (u32 i = 1; i < w->section_count; i++) {
        Section* s = &w->sections[i];
        SymbolRow row = {};
        row.name = w->names.data[s->name].text;
        row.section = s->number;
        row.cls = CLASS_STATIC;
        row.aux_kind = AUX_SECTION;
        row.aux = i;
        s->row = row_add(w, row, 1);
        // The linker takes the first symbol after a COMDAT section's own as the one it is known by.
        if (s->pool) {
            row = {};
            row.name = pool_name(w, cg->pool.data[s->pool - 1]);
            row.section = s->number;
            row.cls = CLASS_EXTERNAL;
            w->pool_places[s->pool - 1].row = 1 + row_add(w, row, 0);
        } else if (s->selection && s->selection != SEL_ASSOCIATIVE) {
            name_defined(w, s->key);
        }
    }

    SymbolRow feat = {};
    feat.name = str_lit("@feat.00");
    feat.section = SECTION_ABSOLUTE;
    feat.cls = CLASS_STATIC;
    feat.value = w->feat00;
    row_add(w, feat, 0);

    for (u32 i = 1; i < m->functions.count; i++) {
        u32 symbol = m->functions.data[i].symbol;
        if (!is_emitted(m->symbols.data[symbol])) continue;
        if (!w->places[symbol].section) {
            fail(w, "no code for the function %s", name_text(w, symbol).text);
            return;
        }
        name_defined(w, symbol);
    }
    for (u32 i = 1; i < m->variables.count; i++) {
        u32 symbol = m->variables.data[i].symbol;
        if (w->places[symbol].section || m->symbols.data[symbol].linkage == L_COMMON) name_defined(w, symbol);
    }
    for (u32 i = 0; i < w->alias_count; i++) name_defined(w, w->aliases[i]);

    for (u32 i = 1; w->same_as && i < m->symbols.count; i++) {
        if (!w->same_as[i]) continue;
        w->places[i].row = w->places[w->same_as[i]].row;
    }

    // What other objects define: only what this one refers to, and every symbol that may be missing.
    for (u32 i = 1; i < m->symbols.count; i++) {
        const Symbol& s = m->symbols.data[i];
        Place* place = &w->places[i];
        if (!place->row && place->section) {
            place->row = 1 + w->sections[place->section].row;
            place->bias = place->value;
        } else if (!place->row && s.linkage == L_EXTERN_WEAK && s.kind != SYM_NONE) {
            SymbolRow absent = {};
            absent.section = SECTION_ABSOLUTE;
            absent.cls = CLASS_EXTERNAL;
            place->row = 1 + row_weak(w, plain_name(w, i), absent);
        } else if (!place->row && w->referenced[i]) {
            if (s.linkage == L_APPENDING || is_local(s.linkage)) fail(w, "a reference to %s, which is not in the object", name_text(w, i).text);
            place->row = 1 + row_undefined(w, plain_name(w, i));
        }
        if (w->import_rows[i]) w->import_rows[i] = 1 + row_undefined(w, join(w->scratch, str_lit("__imp_"), plain_name(w, i)));
    }
    for (u32 i = 0; i < cg->pool.count; i++) {
        Place* place = &w->pool_places[i];
        if (place->row) continue;
        place->row = 1 + w->sections[place->section].row;
        place->bias = place->value;
    }
    bool fltused = false;
    for (u32 i = 0; i < cg->externs.count; i++) {
        // (When the module has a symbol of that name after all, it is that one.)
        StrId id = {};
        if (strtab_find(&m->strings, cg->externs.data[i], &id) && id.value < m->symbol_of_name.count) {
            const Place& place = w->places[m->symbol_of_name.data[id.value]];
            if (place.row && !place.bias) w->extern_rows[i] = place.row;
        }
        if (!w->extern_rows[i]) w->extern_rows[i] = 1 + row_undefined(w, cg->externs.data[i]);
        fltused = fltused || str_eq(cg->externs.data[i], str_lit("_fltused"));
    }
    if (floating_point && !fltused) {
        StrId id = {};
        bool known = strtab_find(&m->strings, str_lit("_fltused"), &id) && id.value < m->symbol_of_name.count &&
                     w->places[m->symbol_of_name.data[id.value]].row;
        if (!known) row_undefined(w, str_lit("_fltused"));
    }
}

// ---- 5. fill --------------------------------------------------------------------------------------

// Where the bytes at `offset` of a section go, with the gap before them filled. `size` bytes must follow.
u8* fill_at(Writer* w, Section* s, u32 offset, u32 size) {
    u8* raw = w->file + s->raw;
    // (int3 between functions: nothing runs into the next one unnoticed.)
    if (offset > s->filled) memset(raw + s->filled, s->flags & SCN_CODE ? 0xCC : 0, offset - s->filled);
    s->filled = offset + size;
    return raw + offset;
}

void put_reloc(Writer* w, Section* s, u32 offset, u32 row, u16 type) {
    u8* p = w->file + s->relocs + u64{s->relocs_filled++} * RELOC_SIZE;
    put32(p, offset);
    put32(p + 4, row);
    put16(p + 8, type);
}

void put_address(Writer* w, Section* s, u8* at, u32 offset, const Place& target, i64 addend) {
    u64 value = static_cast<u64>(addend) + target.bias;
    memcpy(at, &value, 8);
    put_reloc(w, s, offset, target.row - 1, REL_ADDR64);
}

void fill_pool(Writer* w) {
    const Codegen* cg = w->cg;
    for (u32 i = 0; i < cg->pool.count; i++) {
        const PoolConst& c = cg->pool.data[i];
        Section* s = &w->sections[w->pool_places[i].section];
        u32 offset = w->pool_places[i].value;
        u8* at = fill_at(w, s, offset, c.size);
        memcpy(at, cg->pool_data.data + c.data, c.size);
        for (const Reloc *r = cg->pool_relocs.data + c.first_reloc, *end = r + c.reloc_count; r < end; r++) {
            put_address(w, s, at + r->offset, offset + r->offset, w->places[r->symbol], r->addend);
        }
    }
}

void fill_functions(Writer* w) {
    const Module* m = w->m;
    const Codegen* cg = w->cg;
    for (const FunctionCode& f : cg->functions) {
        const Place& place = w->places[m->functions.data[f.function].symbol];
        if (!place.section) continue;
        Section* s = &w->sections[place.section];
        u8* at = fill_at(w, s, place.value, f.code_size);
        memcpy(at, cg->code.data + f.code, f.code_size);
        for (const CodeReloc *r = cg->relocs.data + f.first_reloc, *end = r + f.reloc_count; r < end; r++) {
            u32 payload = ref_payload(r->ref);
            u32 row = 0;
            u32 bias = 0;
            switch (ref_kind(r->ref)) {
                case REF_SYMBOL: row = w->places[payload].row; bias = w->places[payload].bias; break;
                case REF_IMPORT: row = w->import_rows[payload]; break;
                case REF_POOL: row = w->pool_places[payload].row; bias = w->pool_places[payload].bias; break;
                default: row = w->extern_rows[payload]; break;
            }
            put32(at + r->offset, static_cast<u32>(r->addend) + bias);
            put_reloc(w, s, place.value + r->offset, row - 1, r->kind == CR_SECREL ? REL_SECREL : REL_REL32);
        }
    }
}

// The unwind information of a function's parts, last part first, then the words of its exception
// tables: so they come straight after the first part's, where PART_WORDS wants them. The .pdata
// entries are in the order of the code.
void fill_unwind(Writer* w) {
    const Module* m = w->m;
    const Codegen* cg = w->cg;
    for (const FunctionCode& f : cg->functions) {
        const Place& place = w->places[m->functions.data[f.function].symbol];
        if (!f.part_count || !place.section) continue;
        const Section& text = w->sections[place.section];
        Section* xdata = &w->sections[text.xdata];
        Section* pdata = &w->sections[text.pdata];
        const CodePart* parts = cg->parts.data + f.first_part;
        u32 infos = static_cast<u32>(align_up(xdata->filled, 4)), words = infos;
        for (u32 k = 0; k < f.part_count; k++) words += unwind_size(parts[k]);
        u32 entries = static_cast<u32>(align_up(pdata->filled, 4));
        u8* entry = fill_at(w, pdata, entries, 12 * f.part_count);
        for (u32 k = 0, info = words; k < f.part_count; k++) {
            info -= unwind_size(parts[k]);
            put32(entry + 12 * k, place.value + parts[k].start);
            put32(entry + 12 * k + 4, place.value + parts[k].end);
            put32(entry + 12 * k + 8, info);
            put_reloc(w, pdata, entries + 12 * k, text.row, REL_ADDR32NB);
            put_reloc(w, pdata, entries + 12 * k + 4, text.row, REL_ADDR32NB);
            put_reloc(w, pdata, entries + 12 * k + 8, xdata->row, REL_ADDR32NB);
        }
        for (u32 k = f.part_count; k-- > 0;) {
            const CodePart& part = parts[k];
            u32 info = k + 1 == f.part_count ? infos : xdata->filled;
            u8* at = fill_at(w, xdata, info, unwind_size(part));
            at[0] = part.handler ? 1 | 3 << 3 : 1;  // the format's version; called for exceptions and to unwind
            at[1] = part.prologue_size;
            at[2] = part.unwind_count;
            at[3] = part.frame_register;
            if (part.unwind_count) memcpy(at + 4, cg->unwind.data + part.first_unwind, part.unwind_count * 2u);
            if (part.unwind_count & 1) put16(at + 4 + part.unwind_count * 2u, 0);
            if (!part.handler) continue;
            u32 handler = 4 + 2 * ((part.unwind_count + 1u) & ~1u);
            put32(at + handler, w->places[f.personality].bias);
            put_reloc(w, xdata, info + handler, w->places[f.personality].row - 1, REL_ADDR32NB);
            if (part.handler != PART_TABLE) continue;
            put32(at + handler + 4, words);
            put_reloc(w, xdata, info + handler + 4, xdata->row, REL_ADDR32NB);
        }
        if (!f.eh_word_count) continue;
        u8* at = fill_at(w, xdata, words, 4 * f.eh_word_count);
        memcpy(at, cg->eh_words.data + f.first_eh_word, 4 * u64{f.eh_word_count});
        for (const EhReloc *r = cg->eh_relocs.data + f.first_eh_reloc, *end = r + f.eh_reloc_count; r < end; r++) {
            u32 bias = r->base == EH_CODE ? place.value : r->base == EH_WORDS ? words : w->places[r->base].bias;
            u32 row = r->base == EH_CODE ? text.row : r->base == EH_WORDS ? xdata->row : w->places[r->base].row - 1;
            put32(at + 4 * r->word, cg->eh_words.data[f.first_eh_word + r->word] + bias);
            put_reloc(w, xdata, words + 4 * r->word, row, REL_ADDR32NB);
        }
    }
}

void fill_debug(Writer* w) {
    for (u32 i = 0; i < w->debug.pieces.count; i++) {
        const DebugPiece& piece = w->debug.pieces.data[i];
        Section* s = &w->sections[w->debug_places[i].section];
        if (!s->filled) put32(fill_at(w, s, 0, 4), CODEVIEW_SIGNATURE);
        u32 offset = w->debug_places[i].value;
        u8* at = fill_at(w, s, offset, piece.size);
        memcpy(at, w->debug.bytes.data + piece.first, piece.size);
        for (const DebugReloc *r = w->debug.relocs.data + piece.first_reloc, *end = r + piece.reloc_count; r < end; r++) {
            // The function's offset in its section, and after it the section's number.
            const Place& place = w->places[r->symbol];
            u32 distance = 0;
            memcpy(&distance, at + r->offset, 4);
            put32(at + r->offset, place.bias + distance);
            put_reloc(w, s, offset + r->offset, place.row - 1, REL_SECREL);
            put_reloc(w, s, offset + r->offset + 4, place.row - 1, REL_SECTION);
        }
    }
    if (w->debug_types) {
        u8* at = fill_at(w, &w->sections[w->debug_types], 0, static_cast<u32>(4 + w->debug.types.len));
        put32(at, CODEVIEW_SIGNATURE);
        memcpy(at + 4, w->debug.types.data, w->debug.types.len);
    }
    if (w->debug_hashes) {
        // What section this is, its version (0) and the kind of hash (BLAKE3).
        constexpr u32 MAGIC = 0x133C9C5, BLAKE3 = 2;
        u8* at = fill_at(w, &w->sections[w->debug_hashes], 0, static_cast<u32>(8 + w->debug.hashes.len));
        put32(at, MAGIC);
        put32(at + 4, BLAKE3 << 16);
        memcpy(at + 8, w->debug.hashes.data, w->debug.hashes.len);
    }
}

void fill_structors(Writer* w) {
    for (const Structor& entry : w->structors) {
        Section* s = &w->sections[entry.section];
        put_address(w, s, fill_at(w, s, entry.offset, 8), entry.offset, w->places[entry.function], entry.addend);
    }
}

void fill_variables(Writer* w) {
    const Module* m = w->m;
    for (u32 i = 1; i < m->variables.count; i++) {
        const Variable& v = m->variables.data[i];
        const Place& place = w->places[v.symbol];
        if (!place.section) continue;
        Section* s = &w->sections[place.section];
        if (s->flags & SCN_UNINIT) continue;
        u8* at = fill_at(w, s, place.value, static_cast<u32>(v.size));
        if (v.zero) {
            memset(at, 0, v.size);
            continue;
        }
        if (v.size) memcpy(at, m->data.data + v.data, v.size);
        for (const Reloc *r = m->relocs.data + v.first_reloc, *end = r + v.reloc_count; r < end; r++) {
            u32 offset = place.value + r->offset;
            if (!(r->symbol & RELOC_RARE)) {
                put_address(w, s, at + r->offset, offset, w->places[r->symbol], r->addend);
                continue;
            }
            const RareReloc& rare = m->rare_relocs.data[r->symbol & ~RELOC_RARE];
            Patch p = patch_of(w, rare.addr, rare.size, place.section, offset);
            u64 value = static_cast<u64>(p.value);
            if (p.type) {
                if (p.symbol) value += w->places[p.target].bias;
                put_reloc(w, s, offset, p.symbol ? w->places[p.target].row - 1 : w->sections[p.target].row, p.type);
            }
            memcpy(at + r->offset, &value, rare.size);
        }
    }
}

// ---- 4 and 6. the file ----------------------------------------------------------------------------

// A name in its 8 bytes: the text itself, or where it is in the string table. A section's header says
// that in text ("/123", or "//" and base 64 for an offset of more than 7 digits), a symbol's in binary.
void put_symbol_name(u8* p, Str name, u32 string) {
    memset(p, 0, 8);
    if (name.len > 8) {
        put32(p + 4, string);
    } else if (name.len) {
        memcpy(p, name.data, name.len);
    }
}

void put_section_name(u8* p, const SectionName& name) {
    if (!name.string) {
        put_symbol_name(p, name.text, 0);
        return;
    }
    memset(p, 0, 8);
    p[0] = '/';
    if (name.string <= 9999999) {
        char digits[20];
        u32 len = format_u64(digits, name.string);
        memcpy(p + 1, digits, len);
        return;
    }
    p[1] = '/';
    u32 value = name.string;
    for (u32 i = 0; i < 6; i++) {
        p[7 - i] = static_cast<u8>("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"[value & 63]);
        value >>= 6;
    }
}

// Gives every section its place in the file. Returns the size up to the symbol table, or 0 when that
// is more than the format can say.
u64 lay_out_file(Writer* w) {
    u64 at = (w->bigobj ? 56 : 20) + u64{w->section_count - 1} * SECTION_HEADER_SIZE;
    for (u32 i = 1; i < w->section_count; i++) {
        Section* s = &w->sections[i];
        if (s->size && !(s->flags & SCN_UNINIT)) {
            s->raw = static_cast<u32>(at);
            at += s->size;
        }
        if (s->reloc_count) {
            s->relocs = static_cast<u32>(at);
            at += u64{s->reloc_count} * RELOC_SIZE;
            if (s->reloc_count >= 0xFFFF) {
                // The header's 16 bits do not hold the count: it goes in a relocation before the others.
                s->flags |= SCN_NRELOC_OVFL;
                at += RELOC_SIZE;
            }
        }
        if (at > 0xFFFFFFFFull) return 0;
    }
    return at;
}

void write_headers(Writer* w, u32 symbol_table) {
    u8* p = w->file;
    u32 count = w->section_count - 1;
    // (No time stamp: the same input gives the same bytes.)
    if (w->bigobj) {
        memset(p, 0, 56);
        put16(p + 2, 0xFFFF);
        put16(p + 4, 2);
        put16(p + 6, 0x8664);
        memcpy(p + 12, BIGOBJ_CLASS_ID, 16);
        put32(p + 44, count);
        put32(p + 48, symbol_table);
        put32(p + 52, w->record_count);
        p += 56;
    } else {
        memset(p, 0, 20);
        put16(p, 0x8664);
        put16(p + 2, count);
        put32(p + 8, symbol_table);
        put32(p + 12, w->record_count);
        p += 20;
    }
    for (u32 i = 1; i < w->section_count; i++) {
        Section* s = &w->sections[i];
        u8* h = p + u64{static_cast<u32>(s->number) - 1} * SECTION_HEADER_SIZE;
        bool overflow = (s->flags & SCN_NRELOC_OVFL) != 0;
        put_section_name(h, w->names.data[s->name]);
        put32(h + 8, 0);
        put32(h + 12, 0);
        put32(h + 16, s->size);
        put32(h + 20, s->raw);
        put32(h + 24, s->relocs);
        put32(h + 28, 0);
        put16(h + 32, overflow ? 0xFFFF : s->reloc_count);
        put16(h + 34, 0);
        put32(h + 36, s->flags | (s->align_log2 + 1u) << 20);
        if (s->raw) s->checksum = crc_of(w->file + s->raw, s->size, 0);
    }
}

// The symbol table and, after it, the string table.
void write_symbols(Writer* w, u32 symbol_table) {
    const u32 record = w->bigobj ? 20 : 18;
    u8* p = w->file + symbol_table;
    u8* strings = p + u64{w->record_count} * record;
    put32(strings, w->string_size);
    u32 string = 4;
    for (const SectionName& name : w->names) {
        if (!name.string) continue;
        memcpy(strings + string, name.text.data, name.text.len);
        strings[string + name.text.len] = 0;
        string += static_cast<u32>(name.text.len) + 1;
    }
    for (u32 i = 0; i < w->row_count; i++) {
        const SymbolRow& row = w->rows[i];
        put_symbol_name(p, row.name, string);
        if (row.name.len > 8) {
            memcpy(strings + string, row.name.data, row.name.len);
            strings[string + row.name.len] = 0;
            string += static_cast<u32>(row.name.len) + 1;
        }
        put32(p + 8, row.value);
        u8* q = p + 12;
        if (w->bigobj) {
            put32(q, static_cast<u32>(row.section));
            q += 4;
        } else {
            put16(q, static_cast<u32>(row.section));
            q += 2;
        }
        put16(q, row.type);
        q[2] = row.cls;
        q[3] = 0;
        p += record;
        if (row.aux_kind == AUX_NONE) continue;
        q[3] = 1;
        if (row.aux_kind == AUX_FILE) {
            u32 records = source_records(w);
            q[3] = static_cast<u8>(records);
            memset(p, 0, u64{records} * record);
            if (records) memcpy(p, w->source.data, w->source.len);
            p += u64{records} * record;
            continue;
        }
        memset(p, 0, record);
        if (row.aux_kind == AUX_SECTION) {
            const Section& s = w->sections[row.aux];
            u32 number = static_cast<u32>(s.number);
            if (s.selection == SEL_ASSOCIATIVE) number = static_cast<u32>(w->sections[w->places[s.key].section].number);
            put32(p, s.size);
            put16(p + 4, min_of(s.reloc_count, 0xFFFFu));
            put32(p + 8, s.checksum);
            put16(p + 12, number);
            p[14] = s.selection;
            if (w->bigobj) put16(p + 16, number >> 16);
        } else {
            put32(p, row.aux_kind == AUX_WEAK_SYMBOL ? w->places[row.aux].row - 1 : row.aux);
            put32(p + 4, WEAK_SEARCH_ALIAS);
        }
        p += record;
    }
    UC_CHECK(p == strings && string == w->string_size);
}

Str write_object(Writer* w, Arena* out) {
    Module* m = w->m;
    const Codegen* cg = w->cg;
    Arena* scratch = w->scratch;
    // Known before anything is made: at most this many sections and rows. (An unwind pair, a code
    // section and one of debug information per function; a section per variable, and one for what describes it; one per constant and
    // initializer; the fixed ones, .rdata, .drectve.)
    u32 structors = 0;
    for (u32 i = 1; i < m->variables.count; i++) {
        const Variable& v = m->variables.data[i];
        if (m->symbols.data[v.symbol].linkage == L_APPENDING) structors += v.reloc_count;
    }
    u64 capacity = 16 + (m->compile_unit ? 4 : 3) * u64{cg->functions.count} + m->variables.count + m->debug_globals.count + cg->pool.count + structors;
    if (capacity > 0x7FFFFFFF) {
        fail(w, "too many sections");
        return Str{};
    }
    w->section_capacity = static_cast<u32>(capacity);
    w->sections = push_array_zero<Section>(scratch, capacity);
    w->section_count = 1;
    w->section_index.init(scratch, 64);
    w->names.init(scratch, 32);
    w->name_index.init(scratch, 32);
    w->structors.init(scratch, structors);
    w->directives.init(scratch);
    w->places = push_array_zero<Place>(scratch, m->symbols.count);
    w->referenced = push_array_zero<u8>(scratch, m->symbols.count);
    w->import_rows = push_array_zero<u32>(scratch, m->symbols.count);
    w->pool_places = push_array_zero<Place>(scratch, cg->pool.count);
    w->extern_rows = push_array_zero<u32>(scratch, cg->externs.count);
    StrId id = {};
    if (strtab_find(&m->strings, str_lit("__ImageBase"), &id) && id.value < m->symbol_of_name.count) {
        u32 symbol = m->symbol_of_name.data[id.value];
        if (!(m->symbols.data[symbol].flags & SF_DEFINED)) w->image_base = symbol;
    }

    // (Every object has these three, empty or not.)
    section_plain(w, str_lit(".text"), FLAGS_TEXT);
    section_plain(w, str_lit(".data"), FLAGS_DATA);
    section_plain(w, str_lit(".bss"), FLAGS_BSS);
    for (u32 i = S_TEXT; i < S_FIXED_COUNT; i++) w->sections[i].align_log2 = 2;

    find_comdat_keys(w);
    if (w->failed) return Str{};
    place_pool(w);
    place_functions(w);
    place_unwind(w);
    place_variables(w);
    if (w->failed) return Str{};
    place_aliases(w);
    read_module_lines(w);
    make_directives(w);
    place_debug(w);
    if (w->failed) return Str{};
    for (u32 i = 1; i < w->section_count; i++) {
        const Section& s = w->sections[i];
        if (s.selection == SEL_ASSOCIATIVE && !w->places[s.key].section) fail(w, "a section that goes with %s, which has none", name_text(w, s.key).text);
    }

    count_references(w);
    if (w->failed) return Str{};
    number_sections(w);
    w->bigobj = w->section_count - 1 > MAX_SECTIONS_16;
    // (A weak symbol has two rows; a symbol may be imported as well as referred to.)
    u64 rows = 8 + 2 * u64{w->section_count} + 3 * u64{m->symbols.count} + cg->externs.count;
    w->row_capacity = static_cast<u32>(min_of<u64>(rows, 0xFFFFFFFF));
    w->rows = push_array<SymbolRow>(scratch, w->row_capacity);
    name_symbols(w, uses_floating_point(m));
    if (w->failed) return Str{};

    u64 symbol_table = lay_out_file(w);
    u64 size = symbol_table + u64{w->record_count} * (w->bigobj ? 20 : 18) + w->string_size;
    if (!symbol_table || size > 0xFFFFFFFFull) {
        fail(w, "an object of 4 GB or more");
        return Str{};
    }
    w->file = push_array<u8>(out, size);
    for (u32 i = 1; i < w->section_count; i++) {
        Section* s = &w->sections[i];
        if (!(s->flags & SCN_NRELOC_OVFL)) continue;
        put_reloc(w, s, s->reloc_count + 1, 0, 0);
    }
    fill_pool(w);
    fill_functions(w);
    fill_unwind(w);
    fill_structors(w);
    fill_variables(w);
    fill_debug(w);
    if (w->drectve) {
        Section* s = &w->sections[w->drectve];
        memcpy(fill_at(w, s, 0, w->directives.count), w->directives.data, w->directives.count);
    }
    if (w->failed) return Str{};
#if UC_DEBUG
    for (u32 i = 1; i < w->section_count; i++) {
        const Section& s = w->sections[i];
        UC_ASSERT(!s.raw || s.filled == s.size);
        UC_ASSERT(s.relocs_filled == s.reloc_count + ((s.flags & SCN_NRELOC_OVFL) ? 1u : 0u));
    }
#endif
    write_headers(w, static_cast<u32>(symbol_table));
    write_symbols(w, static_cast<u32>(symbol_table));
    return Str{reinterpret_cast<const char*>(w->file), size};
}

}  // namespace

Str coff_write(Module* m, const Codegen* cg, CoffOptions options, Arena* out, Arena* scratch, CoffError* error) {
    UC_CHECK(out != scratch);
    error->message[0] = 0;
    Temp temp = temp_begin(scratch);
    Writer writer = {};
    if (options.function_sections || options.data_sections) {
        writer.same_as = push_array_zero<u32>(scratch, m->symbols.count);
        sections_of_their_own(m, options, writer.same_as, scratch);
    }
    writer.m = m;
    writer.cg = cg;
    writer.scratch = scratch;
    writer.error = error;
    Str object = write_object(&writer, out);
    temp_end(temp);
    return object;
}

}  // namespace uc::be
