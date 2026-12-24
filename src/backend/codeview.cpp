// The records are those LLVM writes (lib/CodeGen/AsmPrinter/CodeViewDebug.cpp), in the same order;
// tools/backend/compare_debug_info.py compares the two. The format is described in LLVM's
// docs/PDB/CodeViewSymbols.rst and in Microsoft's microsoft-pdb repository (cvinfo.h).
#include "backend/codeview.h"

#include "backend/codeview_types.h"
#include "backend/metadata.h"
#include "backend/x64.h"
#include "base/hash.h"
#include "base/hash_index.h"

#include <algorithm>
#include <cstring>

namespace uc::be {

namespace {

enum : u32 { SUB_SYMBOLS = 0xF1, SUB_LINES = 0xF2, SUB_STRINGS = 0xF3, SUB_FILES = 0xF4 };
enum : u16 {
    S_FRAMEPROC = 0x1012, S_OBJNAME = 0x1101, S_THUNK32 = 0x1102, S_COMPILE3 = 0x113C, S_LPROC32_ID = 0x1146, S_GPROC32_ID = 0x1147,
    S_PROC_ID_END = 0x114F, S_UDT = 0x1108, S_LOCAL = 0x113E, S_BLOCK32 = 0x1103, S_END = 0x0006,
    S_LDATA32 = 0x110C, S_GDATA32 = 0x110D, S_LTHREAD32 = 0x1112, S_GTHREAD32 = 0x1113, S_DEFRANGE_REGISTER = 0x1141, S_DEFRANGE_FRAMEPOINTER_REL = 0x1142,
    S_DEFRANGE_REGISTER_REL = 0x1145, S_BUILDINFO = 0x114C,
};
enum : u8 { PROC_HAS_FP = 0x01, PROC_NORETURN = 0x08, PROC_NOINLINE = 0x40, PROC_OPTIMIZED = 0x80 };
enum : u32 {
    FP_ALLOCA = 0x1, FP_SETJMP = 0x2, FP_ASM = 0x8, FP_CXX_EH = 0x10, FP_INLINE = 0x20, FP_SEH = 0x40, FP_NAKED = 0x80, FP_SAFE_BUFFERS = 0x2000,
    FP_LOCAL_BASE_SHIFT = 14, FP_PARAM_BASE_SHIFT = 16,  // where variables and parameters are found from: BASE_*
    BASE_STACK_POINTER = 1, BASE_FRAME_POINTER = 2,
};
constexpr u16 MACHINE_X64 = 0xD0;
// A record's length has 16 bits, and what is before the name in it is short.
constexpr u64 MAX_NAME = 0xEFFF;

struct File {
    Str path;
    Str checksum;  // in hexadecimal
    u32 kind;      // of the checksum; 0: none
    u32 entry;     // where it is in the table of files, which is how a line table names it
};
UC_ASSERT_PLAIN_DATA(File);

// A variable that is not in a function's frame.
struct Global {
    Str name;
    u32 symbol, type, scope;
    u32 function;  // the one it is declared in (a static variable); 0: none
    bool local;    // only this module sees it
};
UC_ASSERT_PLAIN_DATA(Global);

// A variable of the function being written, as its node describes it.
struct Local {
    Str name;
    u32 type, argument;  // argument: which parameter it is, from 1
    u32 next;            // of its scope, in Writer::locals plus one
};
UC_ASSERT_PLAIN_DATA(Local);

// A block of the function being written, or, first, the function itself.
struct ScopeInfo {
    u32 node, parent;    // parent: in Writer::scopes
    u32 first_local, last_local;    // in Writer::locals plus one
    u32 first_static, last_static;  // in Writer::statics plus one
    u32 stretch;         // the last of its stretches, plus one
};
UC_ASSERT_PLAIN_DATA(ScopeInfo);

// The code of a block in one part of the function: from its first instruction to its last, with what is between.
struct Stretch {
    u32 scope;
    u32 start, end;
    u32 first_child, last_child, next;  // the blocks in it, in Writer::stretches plus one
};
UC_ASSERT_PLAIN_DATA(Stretch);

struct StaticOf { u32 global, next; };  // of a scope: in Writer::globals; the next in Writer::statics plus one
UC_ASSERT_PLAIN_DATA(StaticOf);

struct Writer {
    const Module* m;
    const Codegen* cg;
    Arena* arena;
    DebugSymbols* out;
    Array<File> files;
    HashIndex file_index;  // by path
    u32 files_size;
    u32* file_of_scope;    // by metadata node: an entry of `files` plus one
    TypeTable types;
    Array<Global> globals;  // those in functions first, by function; in each part in the order the module lists them
    u32 static_count;       // how many are in functions
    // Of the function being written.
    Array<Local> locals;    // beside its variables
    Array<StaticOf> statics;
    Array<ScopeInfo> scopes;
    Array<Stretch> stretches;
    u32* scope_at;          // by metadata node: its entry of `scopes`, when that is of this node
};
UC_ASSERT_PLAIN_DATA(Writer);

// ---- bytes ----------------------------------------------------------------------------------------

void put(Writer* w, const void* bytes, u64 size) { w->out->bytes.append(static_cast<const u8*>(bytes), static_cast<u32>(size)); }
void put8(Writer* w, u8 v) { w->out->bytes.push(v); }
void put16(Writer* w, u16 v) { put(w, &v, 2); }
void put32(Writer* w, u32 v) { put(w, &v, 4); }
void align4(Writer* w) {
    while (w->out->bytes.count & 3) put8(w, 0);
}
void put_name(Writer* w, Str name) {
    put(w, name.data, min_of(name.len, MAX_NAME));
    put8(w, 0);
}
void put_place(Writer* w, u32 symbol, u32 distance = 0) {
    DebugPiece* piece = &w->out->pieces.last();
    w->out->relocs.push(DebugReloc{w->out->bytes.count - piece->first, symbol});
    piece->reloc_count++;
    put32(w, distance);
    put16(w, 0);
}

// A subsection: what it is, how long it is, and its contents, filled to four bytes (which are not counted).
u32 begin_subsection(Writer* w, u32 kind) {
    put32(w, kind);
    put32(w, 0);
    return w->out->bytes.count;
}
void end_subsection(Writer* w, u32 start) {
    u32 size = w->out->bytes.count - start;
    memcpy(w->out->bytes.data + start - 4, &size, 4);
    align4(w);
}

// A symbol record: its length, what it is, and its contents, filled to four bytes (which are counted).
u32 begin_record(Writer* w, u16 kind) {
    put16(w, 0);
    put16(w, kind);
    return w->out->bytes.count - 2;
}
void end_record(Writer* w, u32 start) {
    align4(w);
    u16 size = static_cast<u16>(w->out->bytes.count - start);
    memcpy(w->out->bytes.data + start - 2, &size, 2);
}

void begin_piece(Writer* w, u32 symbol) { w->out->pieces.push(DebugPiece{symbol, w->out->bytes.count, 0, w->out->relocs.count, 0}); }
void end_piece(Writer* w) { w->out->pieces.last().size = w->out->bytes.count - w->out->pieces.last().first; }

// ---- source files ---------------------------------------------------------------------------------

bool starts_with(Str s, char c) { return s.len && s.data[0] == c; }

}  // namespace

// The file's whole path. Windows paths are tidied as LLVM does it, by their text alone: backslashes, and
// no "\.\", "\x\..\" or "\\" in them.
Str codeview_path(Arena* arena, Str folder, Str name) {
    if (starts_with(name, '/')) return name;
    bool unix_path = starts_with(folder, '/');
    bool whole = !unix_path && name.len > 1 && name.data[1] == ':';
    char* text = push_array<char>(arena, folder.len + 1 + name.len);
    u64 len = 0;
    if (!whole) {
        memcpy(text, folder.data, folder.len);
        len = folder.len;
        if (!unix_path || folder.data[folder.len - 1] != '/') text[len++] = unix_path ? '/' : '\\';
    }
    memcpy(text + len, name.data, name.len);
    len += name.len;
    if (unix_path) return Str{text, len};

    for (u64 i = 0; i < len; i++) {
        if (text[i] == '/') text[i] = '\\';
    }
    // The start of the first `part` from `from` on, or `len`.
    auto find = [&](Str part, u64 from) {
        while (from + part.len <= len && memcmp(text + from, part.data, part.len) != 0) from++;
        return from + part.len <= len ? from : len;
    };
    auto erase = [&](u64 from, u64 count) {
        memmove(text + from, text + from + count, len - from - count);
        len -= count;
    };
    for (u64 at = 0; (at = find(str_lit("\\.\\"), at)) < len;) erase(at, 2);
    for (u64 at = 0; (at = find(str_lit("\\..\\"), at)) < len;) {
        u64 back = at;
        while (back > 0 && text[back - 1] != '\\') back--;
        if (back == 0) break;  // (above the root)
        erase(back - 1, at + 3 - (back - 1));
        at = back - 1;
    }
    for (u64 at = 0; (at = find(str_lit("\\\\"), at)) < len;) erase(at, 1);
    return Str{text, len};
}

namespace {

// The entry of `files` of the file a scope is in.
u32 file_of(Writer* w, u32 scope) {
    if (!scope || scope > w->m->metadata.count) return 0;
    u32* known = &w->file_of_scope[scope - 1];
    if (*known) return *known - 1;
    Str scope_line = md_line(w->m, scope);
    Str line = str_eq(md_kind(scope_line), str_lit("DIFile")) ? scope_line : md_line(w->m, md_ref(md_field(scope_line, str_lit("file"))));
    File file = {};
    Str name = {}, folder = {};
    MdField field = {};
    for (u64 at = 0; md_next(line, &at, &field);) {
        if (str_eq(field.name, str_lit("filename"))) name = md_string(w->arena, field.value);
        else if (str_eq(field.name, str_lit("directory"))) folder = md_string(w->arena, field.value);
        else if (str_eq(field.name, str_lit("checksum"))) file.checksum = field.value;
        else if (str_eq(field.name, str_lit("checksumkind"))) file.kind = str_eq(field.value, str_lit("CSK_MD5")) ? 1 : str_eq(field.value, str_lit("CSK_SHA1")) ? 2 : 3;
    }
    file.path = codeview_path(w->arena, folder, name);
    u64 hash = hash_str(file.path);
    u32 index = w->file_index.find(hash, [&](u32 i) { return str_eq(w->files.data[i].path, file.path); });
    if (index == HashIndex::kNone) {
        file.entry = w->files_size;
        w->files_size += static_cast<u32>(align_up(6 + (file.kind ? file.checksum.len / 2 : 0), 4));
        index = w->files.push(file);
        w->file_index.add(hash, index);
    }
    *known = index + 1;
    return index;
}

u8 hex_byte(const char* p) {
    auto digit = [](char c) { return static_cast<u8>(c <= '9' ? c - '0' : (c | 32) - 'a' + 10); };
    return static_cast<u8>(digit(p[0]) << 4 | digit(p[1]));
}

// The table of files, then the strings, which are their paths.
void put_files(Writer* w) {
    if (w->files.count) {
        u32 start = begin_subsection(w, SUB_FILES);
        u32 string = 1;
        for (const File& file : w->files) {
            put32(w, string);
            string += static_cast<u32>(file.path.len) + 1;
            u64 size = file.kind ? file.checksum.len / 2 : 0;
            put8(w, static_cast<u8>(size));
            put8(w, static_cast<u8>(file.kind));
            for (u64 i = 0; i < size; i++) put8(w, hex_byte(file.checksum.data + 2 * i));
            align4(w);
        }
        end_subsection(w, start);
    }
    u32 start = begin_subsection(w, SUB_STRINGS);
    put8(w, 0);
    for (const File& file : w->files) {
        put(w, file.path.data, file.path.len);
        put8(w, 0);
    }
    align4(w);
    end_subsection(w, start);
}

// ---- functions ------------------------------------------------------------------------------------

// What the record of a variable's place calls a register, by how much of it the variable takes.
u16 register_name(const VarPlace& place) {
    u32 r = place.reg;
    if (is_xmm(static_cast<Reg>(r))) {
        r -= XMM0;
        return static_cast<u16>(r < 8 ? 154 + r : 252 + r - 8);
    }
    static constexpr u16 low[4][8] = {
        {1, 2, 3, 4, 327, 326, 324, 325}, {9, 10, 11, 12, 13, 14, 15, 16}, {17, 18, 19, 20, 21, 22, 23, 24}, {328, 330, 331, 329, 335, 334, 332, 333}};
    static constexpr u16 high[4] = {344, 352, 360, 336};
    u32 width = place.size == 1 ? 0 : place.size == 2 ? 1 : place.size <= 4 ? 2 : 3;
    return static_cast<u16>(r < 8 ? low[width][r] : high[width] + r - 8);
}

// Where a variable is from `start` to `end` in the function's code. A record has 16 bits for how much code
// that is, so there may be several.
void put_range(Writer* w, u32 symbol, u16 kind, const void* header, u32 header_size, u32 start, u32 end) {
    constexpr u32 LONGEST = 0xF000;
    while (start < end) {
        u32 size = min_of(end - start, LONGEST);
        u32 record = begin_record(w, kind);
        put(w, header, header_size);
        put_place(w, symbol, start);
        put16(w, static_cast<u16>(size));
        end_record(w, record);
        start += size;
    }
}

void clip(const Stretch* in, u32* start, u32* end) {
    if (!in) return;
    *start = max_of(*start, in->start);
    *end = min_of(*end, in->end);
}

// A variable of the function, or, with `in`, of a block that has that code in part `part`.
void put_variable(Writer* w, const FunctionCode& code, u32 symbol, const VarPlace& place, const Local& local, u32 part, const Stretch* in) {
    u32 type = place.node & DEBUG_VAR_POINTER ? types_reference_to(&w->types, local.type) : types_complete(&w->types, local.type);
    bool in_frame = place.reg == VAR_IN_FRAME && !place.is_near;
    // Where it is in the function's own code, and in the funclets, which find the function's frame by rbp once their prologue is done.
    u32 start = place.start, end = place.end, first_funclet = 1, last_funclet = code.part_count;
    clip(in, &start, &end);
    if (in) {
        first_funclet = max_of(part, 1u);
        last_funclet = part ? part + 1 : 1;
    }
    bool nowhere = place.reg == VAR_NOWHERE || start >= end;
    if (in_frame) {
        for (u32 i = first_funclet; i < last_funclet && nowhere; i++) {
            const CodePart& funclet = w->cg->parts.data[code.first_part + i];
            u32 from = funclet.start + funclet.prologue_size, to = funclet.end;
            clip(in, &from, &to);
            nowhere = from >= to;
        }
    }
    enum : u16 { IS_PARAMETER = 1, IS_OPTIMIZED_OUT = 0x100 };
    u32 record = begin_record(w, S_LOCAL);
    put32(w, type);
    put16(w, static_cast<u16>((local.argument ? IS_PARAMETER : 0) | (nowhere ? IS_OPTIMIZED_OUT : 0)));
    put_name(w, local.name);
    end_record(w, record);
    if (nowhere) return;
    if (place.is_near) {
        u16 header[4] = {register_name(place), 0, 0, 0};
        memcpy(header + 2, &place.offset, 4);
        put_range(w, symbol, S_DEFRANGE_REGISTER_REL, header, 8, start, end);
        return;
    }
    if (!in_frame) {
        u16 header[2] = {register_name(place), 0};
        put_range(w, symbol, S_DEFRANGE_REGISTER, header, 4, start, end);
        return;
    }
    put_range(w, symbol, S_DEFRANGE_FRAMEPOINTER_REL, &place.offset, 4, start, end);
    for (u32 i = first_funclet; i < last_funclet; i++) {
        const CodePart& funclet = w->cg->parts.data[code.first_part + i];
        constexpr u16 REGISTER_RBP = 334;
        u16 header[4] = {REGISTER_RBP, 0, 0, 0};
        memcpy(header + 2, &place.offset, 4);
        u32 from = funclet.start + funclet.prologue_size, to = funclet.end;
        clip(in, &from, &to);
        put_range(w, symbol, S_DEFRANGE_REGISTER_REL, header, 8, from, to);
    }
}

// The variables of a scope: the parameters in their order, then the others in the order they are declared.
void put_variables(Writer* w, const FunctionCode& code, u32 symbol, const ScopeInfo& scope, u32 part, const Stretch* in) {
    const VarPlace* vars = w->cg->vars.data + code.first_var;
    Array<u64> parameters = {};  // the number of each, and where it is in `vars`
    parameters.init(w->arena);
    for (u32 i = scope.first_local; i; i = w->locals.data[i - 1].next) {
        if (u64 argument = w->locals.data[i - 1].argument) parameters.push(argument << 32 | (i - 1));
    }
    std::sort(parameters.begin(), parameters.end());
    for (u64 parameter : parameters) {
        u32 i = static_cast<u32>(parameter);
        put_variable(w, code, symbol, vars[i], w->locals.data[i], part, in);
    }
    for (u32 i = scope.first_local; i; i = w->locals.data[i - 1].next) {
        if (!w->locals.data[i - 1].argument) put_variable(w, code, symbol, vars[i - 1], w->locals.data[i - 1], part, in);
    }
}

// ---- global and static variables ------------------------------------------------------------------

// The function a scope is in, or 0.
u32 function_around(const Module* m, u32 scope) {
    for (u32 left = 1000; scope && left; left--) {  // (Nothing has checked that scopes end.)
        Str line = md_line(m, scope), kind = md_kind(line);
        if (str_eq(kind, str_lit("DISubprogram"))) return scope;
        if (!str_eq(kind, str_lit("DILexicalBlock")) && !str_eq(kind, str_lit("DILexicalBlockFile"))) return 0;
        scope = md_ref(md_field(line, str_lit("scope")));
    }
    return 0;
}

// Reads the compile unit's list of variables, which has their order; a symbol names the entry that describes it.
void read_globals(Writer* w) {
    const Module* m = w->m;
    w->globals.init(w->arena, m->debug_globals.count);
    if (!m->debug_globals.count) return;
    u32* symbol_of = push_array_zero<u32>(w->arena, u64{m->metadata.count} + 1);  // by node
    for (const DebugGlobal& global : m->debug_globals) {
        if (global.node <= m->metadata.count) symbol_of[global.node] = global.symbol;
    }
    Str list = md_list(m, md_field(md_line(m, m->compile_unit), str_lit("globals")));
    u32 node = 0;
    for (u64 at = 0; md_list_next(list, &at, &node);) {
        u32 symbol = node <= m->metadata.count ? symbol_of[node] : 0;
        if (!symbol || m->symbols.data[symbol].linkage == L_AVAILABLE_EXTERNALLY) continue;
        Global g = {};
        g.symbol = symbol;
        u32 declaration = 0;
        MdField field = {};
        for (u64 in = 0; md_next(md_line(m, md_ref(md_field(md_line(m, node), str_lit("var")))), &in, &field);) {
            if (str_eq(field.name, str_lit("name"))) g.name = md_string(w->arena, field.value);
            else if (str_eq(field.name, str_lit("scope"))) g.scope = md_ref(field.value);
            else if (str_eq(field.name, str_lit("type"))) g.type = md_ref(field.value);
            else if (str_eq(field.name, str_lit("isLocal"))) g.local = str_eq(field.value, str_lit("true"));
            else if (str_eq(field.name, str_lit("declaration"))) declaration = md_ref(field.value);
        }
        if (!g.name.len) continue;  // (A string.)
        // Of a class's variable, the declaration in the class says which class.
        if (declaration) g.scope = md_ref(md_field(md_line(m, declaration), str_lit("scope")));
        g.function = function_around(m, g.scope);
        w->static_count += g.function != 0;
        w->globals.push(g);
    }
    // (By their place in the array last, so that the order does not depend on the sort.)
    Global* unsorted = push_array<Global>(w->arena, w->globals.count);
    u64* keys = push_array<u64>(w->arena, w->globals.count);
    for (u32 i = 0; i < w->globals.count; i++) {
        unsorted[i] = w->globals.data[i];
        keys[i] = u64{unsorted[i].function - 1} << 32 | i;  // (0 becomes the largest)
    }
    std::sort(keys, keys + w->globals.count);
    for (u32 i = 0; i < w->globals.count; i++) w->globals.data[i] = unsorted[static_cast<u32>(keys[i])];
}

void put_global(Writer* w, const Global& g) {
    bool thread = w->m->symbols.data[g.symbol].tls != 0;
    u32 type = types_complete(&w->types, g.type);
    // (A debugger finds a function's variable by its own name, as it does the others of the function.)
    Str name = g.function ? g.name : types_qualified_name(&w->types, g.name, g.scope);
    u32 record = begin_record(w, thread ? (g.local ? S_LTHREAD32 : S_GTHREAD32) : g.local ? S_LDATA32 : S_GDATA32);
    put32(w, type);
    put_place(w, g.symbol);
    put_name(w, name);
    end_record(w, record);
}

void put_statics(Writer* w, const ScopeInfo& scope) {
    for (u32 i = scope.first_static; i; i = w->statics.data[i - 1].next) put_global(w, w->globals.data[w->statics.data[i - 1].global]);
}

// ---- the blocks of a function ---------------------------------------------------------------------

// The entry of `scopes` of a block, made when it is new, with those around it. What is in no block is the function's: 0.
u32 scope_of(Writer* w, u32 node) {
    u32 made = 0, inner = 0;  // the first one made here and the last, whose surrounding one is still to be found
    for (u32 left = 1000; left; left--) {  // (Nothing has checked that scopes end.)
        u32 found = 0;
        if (node && node <= w->m->metadata.count) {
            u32 at = w->scope_at[node - 1];
            if (at < w->scopes.count && w->scopes.data[at].node == node) {
                found = at + 1;
            } else {
                Str line = md_line(w->m, node), kind = md_kind(line);
                bool block = str_eq(kind, str_lit("DILexicalBlock"));
                if (block || str_eq(kind, str_lit("DILexicalBlockFile"))) {
                    if (block) {
                        ScopeInfo scope = {};
                        scope.node = node;
                        at = w->scopes.push(scope);
                        w->scope_at[node - 1] = at;
                        if (inner) w->scopes.data[inner].parent = at;
                        if (!made) made = at;
                        inner = at;
                    }
                    node = md_ref(md_field(line, str_lit("scope")));
                    continue;
                }
            }
        }
        // (The function: also for one of another function, which only a broken module has.)
        if (!made) return found ? found - 1 : 0;
        w->scopes.data[inner].parent = found ? found - 1 : 0;
        return made;
    }
    return 0;
}

// The code from `start` to `end`, in the part whose stretches start at `first`, is of a scope, and of those around it.
void add_code(Writer* w, u32 first, u32 scope, u32 start, u32 end) {
    u32 inner = 0;  // a stretch that is new, plus one
    for (;; scope = w->scopes.data[scope].parent) {
        u32 at = w->scopes.data[scope].stretch;
        bool known = at > first;
        if (!known) {
            at = w->stretches.push(Stretch{scope, start, end, 0, 0, 0}) + 1;
            w->scopes.data[scope].stretch = at;
        }
        Stretch* s = &w->stretches.data[at - 1];
        s->end = max_of(s->end, end);
        if (inner) {
            if (s->last_child) w->stretches.data[s->last_child - 1].next = inner;
            else s->first_child = inner;
            s->last_child = inner;
        }
        inner = known ? 0 : at;
        if (!scope) return;
    }
}

// Reads which variables are in which block, and which code is.
void read_scopes(Writer* w, const FunctionCode& code, u32 subprogram, Array<u32>* roots) {
    const Module* m = w->m;
    w->scopes.clear();
    w->stretches.clear();
    w->locals.clear();
    w->statics.clear();
    w->scopes.push(ScopeInfo{subprogram, 0, 0, 0, 0, 0, 0});
    if (subprogram <= m->metadata.count) w->scope_at[subprogram - 1] = 0;
    // Which stretch of code is in which part. (The lines are in order.)
    const LineEntry* lines = w->cg->lines.data + code.first_line;
    u32 line = 0, last = 0xFFFFFFFF, last_scope = 0;
    for (u32 part = 0; part < max_of(code.part_count, 1u); part++) {
        u32 part_end = code.part_count ? w->cg->parts.data[code.first_part + part].end : code.code_size;
        u32 first = w->stretches.count;
        for (; line < code.line_count && lines[line].offset < part_end; line++) {
            u32 node = m->debug_locs.data[lines[line].loc].scope;
            if (node != last) last_scope = scope_of(w, node);
            last = node;
            if (last_scope) add_code(w, first, last_scope, lines[line].offset, line + 1 < code.line_count ? min_of(lines[line + 1].offset, part_end) : part_end);
        }
        roots->push(first < w->stretches.count ? w->scopes.data[0].stretch : 0);
    }
    const VarPlace* vars = w->cg->vars.data + code.first_var;
    for (u32 i = 0; i < code.var_count; i++) {
        Local local = {};
        u32 node = 0;
        MdField field = {};
        for (u64 at = 0; md_next(md_line(m, vars[i].node & ~DEBUG_VAR_POINTER), &at, &field);) {
            if (str_eq(field.name, str_lit("name"))) local.name = md_string(w->arena, field.value);
            else if (str_eq(field.name, str_lit("type"))) local.type = md_ref(field.value);
            else if (str_eq(field.name, str_lit("arg"))) local.argument = md_u32(field.value);
            else if (str_eq(field.name, str_lit("scope"))) node = md_ref(field.value);
        }
        w->locals.push(local);
        // (Of a block that has no code there is nothing to show: no one stops in it.)
        u32 home = scope_of(w, node);  // (may move the scopes)
        ScopeInfo* scope = &w->scopes.data[home];
        if (scope->last_local) w->locals.data[scope->last_local - 1].next = i + 1;
        else scope->first_local = i + 1;
        scope->last_local = i + 1;
    }
    const Global *begin = w->globals.data, *end = begin + w->static_count;
    const Global* g = std::lower_bound(begin, end, subprogram, [](const Global& a, u32 wanted) { return a.function < wanted; });
    for (; g < end && g->function == subprogram; g++) {
        u32 at = w->statics.push(StaticOf{static_cast<u32>(g - begin), 0}) + 1;
        // (It is there also when the block's code is not: then it is one of the block around it.)
        u32 home = scope_of(w, g->scope);
        while (home && !w->scopes.data[home].stretch) home = w->scopes.data[home].parent;
        ScopeInfo* scope = &w->scopes.data[home];
        if (scope->last_static) w->statics.data[scope->last_static - 1].next = at;
        else scope->first_static = at;
        scope->last_static = at;
    }
}

// The blocks in a stretch that have variables, each with its own and the blocks in it.
void put_blocks(Writer* w, const FunctionCode& code, u32 symbol, u32 part, const Stretch& around) {
    for (u32 i = around.first_child; i; i = w->stretches.data[i - 1].next) {
        const Stretch& in = w->stretches.data[i - 1];
        const ScopeInfo& scope = w->scopes.data[in.scope];
        bool shown = scope.first_local || scope.first_static;
        if (shown) {
            u32 record = begin_record(w, S_BLOCK32);
            put32(w, 0);  // (what it is in, and its end: the linker's to fill in)
            put32(w, 0);
            put32(w, in.end - in.start);
            put_place(w, symbol, in.start);
            put_name(w, Str{});
            end_record(w, record);
            put_variables(w, code, symbol, scope, part, &in);
            put_statics(w, scope);
        }
        put_blocks(w, code, symbol, part, in);
        if (shown) end_record(w, begin_record(w, S_END));
    }
}

// The types of the variables outside functions; it is before the module's list of types that this makes them.
void name_globals(Writer* w) {
    for (u32 comdat = 0; comdat < 2; comdat++) {
        for (u32 i = w->static_count; i < w->globals.count; i++) {
            const Global& g = w->globals.data[i];
            if ((w->m->symbols.data[g.symbol].comdat != 0) != (comdat != 0)) continue;
            types_complete(&w->types, g.type);
            types_qualified_name(&w->types, g.name, g.scope);
        }
    }
}

// Those outside functions: together, but one in a COMDAT goes where the COMDAT does.
void put_globals(Writer* w) {
    u32 alone = 0, count = w->globals.count - w->static_count;
    const Global* globals = w->globals.data + w->static_count;
    for (u32 i = 0; i < count; i++) alone += w->m->symbols.data[globals[i].symbol].comdat != 0;
    if (alone < count) {
        begin_piece(w, 0);
        u32 symbols = begin_subsection(w, SUB_SYMBOLS);
        for (u32 i = 0; i < count; i++) {
            if (!w->m->symbols.data[globals[i].symbol].comdat) put_global(w, globals[i]);
        }
        end_subsection(w, symbols);
        end_piece(w);
    }
    for (u32 i = 0; i < count && alone; i++) {
        if (!w->m->symbols.data[globals[i].symbol].comdat) continue;
        begin_piece(w, globals[i].symbol);
        u32 symbols = begin_subsection(w, SUB_SYMBOLS);
        put_global(w, globals[i]);
        end_subsection(w, symbols);
        end_piece(w);
    }
}

// The types that can be asked for by name.
void put_type_names(Writer* w, const Array<NamedType>& names) {
    for (u32 i = 0; i < names.count; i++) {
        NamedType named = names.data[i];
        u32 type = types_complete(&w->types, named.node);
        u32 record = begin_record(w, S_UDT);
        put32(w, type);
        put_name(w, named.name);
        end_record(w, record);
    }
}

u32 frame_options(const Writer* w, const FunctionCode& code, const Function& f, u32 attrs) {
    u32 options = 0;
    if (code.frame_flags & FRAME_ALLOCA) options |= FP_ALLOCA;
    if (code.frame_flags & FRAME_SETJMP) options |= FP_SETJMP;
    if (code.frame_flags & FRAME_ASM) options |= FP_ASM;
    if (f.personality) {
        bool structured = op_kind(f.personality) == OPK_GLOBAL && str_eq(symbol_name(w->m, op_payload(f.personality)), str_lit("__C_specific_handler"));
        options |= structured ? FP_SEH : FP_CXX_EH;
    }
    if (attrs & FA_INLINEHINT) options |= FP_INLINE;
    if (attrs & FA_NAKED) options |= FP_NAKED;
    if (!(attrs & FA_SSP)) options |= FP_SAFE_BUFFERS;
    if (code.frame_size + code.pushed_size) {
        u32 base = code.frame_flags & FRAME_POINTER ? BASE_FRAME_POINTER : BASE_STACK_POINTER;
        options |= base << FP_LOCAL_BASE_SHIFT | base << FP_PARAM_BASE_SHIFT;
    }
    return options;
}

struct Line {
    u32 offset, line, file;
};
UC_ASSERT_PLAIN_DATA(Line);

// The line table: runs of lines of one file, each an offset in the code and the line that starts there.
void put_lines(Writer* w, const FunctionCode& code, u32 symbol, const Line* lines, u32 count) {
    u32 start = begin_subsection(w, SUB_LINES);
    put_place(w, symbol);
    put16(w, 0);  // (no columns)
    put32(w, code.code_size);
    for (u32 i = 0; i < count;) {
        u32 end = i;
        while (end < count && lines[end].file == lines[i].file) end++;
        put32(w, w->files.data[lines[i].file].entry);
        put32(w, end - i);
        put32(w, 12 + 8 * (end - i));
        for (; i < end; i++) {
            put32(w, lines[i].offset);
            put32(w, lines[i].line);
        }
    }
    end_subsection(w, start);
}

void put_function(Writer* w, const FunctionCode& code) {
    const Module* m = w->m;
    const Function& f = m->functions.data[code.function];
    const Symbol& s = m->symbols.data[f.symbol];
    if (!code.line_count || s.linkage == L_AVAILABLE_EXTERNALLY) return;
    Str name = {}, flags = {};
    u32 scope = 0, unit = 0, scope_line = 0;
    MdField field = {};
    for (u64 at = 0; md_next(md_line(m, f.subprogram), &at, &field);) {
        if (str_eq(field.name, str_lit("name"))) name = field.value;
        else if (str_eq(field.name, str_lit("scope"))) scope = md_ref(field.value);
        else if (str_eq(field.name, str_lit("scopeLine"))) scope_line = md_u32(field.value);
        else if (str_eq(field.name, str_lit("flags"))) flags = field.value;
        else if (str_eq(field.name, str_lit("unit"))) unit = md_ref(field.value);
    }
    if (str_eq(md_field(md_line(m, unit), str_lit("emissionKind")), str_lit("NoDebug"))) return;
    types_begin_function(&w->types, f.subprogram);
    bool is_thunk = md_has_flag(flags, str_lit("DIFlagThunk"));
    if (is_thunk) {
        name = Str{};
    } else if (name.len) {
        name = types_qualified_name(&w->types, md_string(w->arena, name), scope);
    } else {
        name = symbol_name(m, f.symbol);
        if (name.len && name.data[0] == 1) name = Str{name.data + 1, name.len - 1};
    }

    begin_piece(w, f.symbol);
    u32 symbols = begin_subsection(w, SUB_SYMBOLS);
    if (is_thunk) {
        // A debugger steps through it, and does not stop here: it has no lines.
        u32 record = begin_record(w, S_THUNK32);
        put32(w, 0);
        put32(w, 0);
        put32(w, 0);
        put_place(w, f.symbol);
        put16(w, static_cast<u16>(code.code_size));
        put8(w, 0);  // (of the ordinary kind)
        put_name(w, symbol_name(m, f.symbol));
        end_record(w, record);
        end_record(w, begin_record(w, S_PROC_ID_END));
        end_subsection(w, symbols);
        end_piece(w);
        return;
    }
    u32 attrs = m->fn_attrs.data[s.attrs].flags;
    u32 record = begin_record(w, s.linkage == L_INTERNAL || s.linkage == L_PRIVATE ? S_LPROC32_ID : S_GPROC32_ID);
    // (Its parent, its end and what follows it: the linker's to fill in.)
    put32(w, 0);
    put32(w, 0);
    put32(w, 0);
    put32(w, code.code_size);
    put32(w, 0);  // (where the body starts and ends: LLVM does not say either)
    put32(w, 0);
    put32(w, types_function(&w->types, f.subprogram));
    put_place(w, f.symbol);
    put8(w, static_cast<u8>(PROC_OPTIMIZED | (code.frame_flags & FRAME_POINTER ? PROC_HAS_FP : 0) | (attrs & FA_NORETURN ? PROC_NORETURN : 0) |
                            (attrs & FA_NOINLINE ? PROC_NOINLINE : 0)));
    put_name(w, name);
    end_record(w, record);
    record = begin_record(w, S_FRAMEPROC);
    put32(w, code.frame_size);
    put32(w, 0);
    put32(w, 0);
    put32(w, code.pushed_size);
    put32(w, 0);
    put16(w, 0);
    put32(w, frame_options(w, code, f, attrs));
    end_record(w, record);
    Array<u32> roots = {};  // by part of the function: the stretch that has its blocks, plus one
    roots.init(w->arena, max_of(code.part_count, 1u));
    read_scopes(w, code, f.subprogram, &roots);
    put_variables(w, code, f.symbol, w->scopes.data[0], 0, nullptr);
    put_statics(w, w->scopes.data[0]);
    for (u32 part = 0; part < roots.count; part++) {
        if (roots.data[part]) put_blocks(w, code, f.symbol, part, w->stretches.data[roots.data[part] - 1]);
    }
    put_type_names(w, w->types.local_names);
    end_record(w, begin_record(w, S_PROC_ID_END));
    end_subsection(w, symbols);

    // The prologue is on the line the function's body starts on.
    Array<Line> lines = {};
    lines.init(w->arena, code.line_count + 1);
    const LineEntry* entries = w->cg->lines.data + code.first_line;
    if (scope_line && entries[0].offset) lines.push(Line{0, scope_line, file_of(w, f.subprogram)});
    for (u32 i = 0; i < code.line_count; i++) {
        const DebugLoc& loc = m->debug_locs.data[entries[i].loc];
        Line next = {entries[i].offset, loc.line, file_of(w, loc.scope)};
        if (lines.count && lines.last().line == next.line && lines.last().file == next.file) continue;
        lines.push(next);
    }
    put_lines(w, code, f.symbol, lines.data, lines.count);
    end_piece(w);
}

// ---- the module -----------------------------------------------------------------------------------

void put_compiler(Writer* w) {
    Str unit = md_line(w->m, w->m->compile_unit);
    Str language = md_field(unit, str_lit("language")), producer = md_string(w->arena, md_field(unit, str_lit("producer")));
    begin_piece(w, 0);
    u32 symbols = begin_subsection(w, SUB_SYMBOLS);
    u32 record = begin_record(w, S_OBJNAME);
    put32(w, 0);
    // (Without the object's path, so that an object does not depend on where it is written.)
    put_name(w, Str{});
    end_record(w, record);
    record = begin_record(w, S_COMPILE3);
    constexpr Str cxx = str_lit("DW_LANG_C_plus_plus"), c = str_lit("DW_LANG_C");
    bool is_cxx = language.len >= cxx.len && memcmp(language.data, cxx.data, cxx.len) == 0;
    bool is_c = !is_cxx && language.len >= c.len && memcmp(language.data, c.data, c.len) == 0;
    put32(w, is_cxx ? 1 : is_c ? 0 : 3);  // (3: assembly, for a language the format has no number for)
    put16(w, MACHINE_X64);
    // The frontend's version is the first number in its name, with up to three more after dots.
    u16 version[4] = {};
    u32 part = 0;
    for (u64 i = 0; i < producer.len; i++) {
        char ch = producer.data[i];
        if (ch >= '0' && ch <= '9') version[part] = static_cast<u16>(min_of<u32>(version[part] * 10u + static_cast<u32>(ch - '0'), 0xFFFF));
        else if (ch == '.' && part < 3) part++;
        else if (ch == '.' || part) break;
    }
    put(w, version, 8);
    // The backend's. (Some of Microsoft's tools refuse an object whose compiler is older than 8.)
    constexpr u16 backend[4] = {20000, 0, 0, 0};
    put(w, backend, 8);
    put_name(w, producer);
    end_record(w, record);
    end_subsection(w, symbols);
    end_piece(w);
}

}  // namespace

void codeview_symbols(const Module* m, const Codegen* cg, Arena* arena, DebugSymbols* out) {
    Writer writer = {};
    Writer* w = &writer;
    w->m = m;
    w->cg = cg;
    w->arena = arena;
    w->out = out;
    out->bytes.init(arena, 4096);
    out->relocs.init(arena, 2 * cg->functions.count);
    out->pieces.init(arena, cg->functions.count + 2);
    w->files.init(arena, 16);
    w->file_index.init(arena, 16);
    w->file_of_scope = push_array_zero<u32>(arena, m->metadata.count);
    w->scope_at = push_array_zero<u32>(arena, m->metadata.count);
    w->locals.init(arena, 64);
    w->statics.init(arena, 16);
    w->scopes.init(arena, 64);
    w->stretches.init(arena, 64);
    types_begin(&w->types, m, arena);
    read_globals(w);
    put_compiler(w);
    for (const FunctionCode& code : cg->functions) put_function(w, code);
    name_globals(w);
    types_retained(&w->types);
    types_begin_function(&w->types, 0);
    put_globals(w);
    begin_piece(w, 0);
    if (w->types.global_names.count) {
        u32 symbols = begin_subsection(w, SUB_SYMBOLS);
        put_type_names(w, w->types.global_names);
        end_subsection(w, symbols);
    }
    put_files(w);
    u32 symbols = begin_subsection(w, SUB_SYMBOLS);
    u32 record = begin_record(w, S_BUILDINFO);
    put32(w, types_build_info(&w->types));
    end_record(w, record);
    end_subsection(w, symbols);
    end_piece(w);
    out->types = Str{reinterpret_cast<const char*>(w->types.bytes.data), w->types.bytes.count};
    out->hashes = Str{reinterpret_cast<const char*>(w->types.hashes.data), u64{w->types.hashes.count} * 8};
}

}  // namespace uc::be
