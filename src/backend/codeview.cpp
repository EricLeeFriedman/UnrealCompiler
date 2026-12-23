// The records are those LLVM writes (lib/CodeGen/AsmPrinter/CodeViewDebug.cpp), in the same order;
// tools/backend/compare_debug_info.py compares the two. The format is described in LLVM's
// docs/PDB/CodeViewSymbols.rst and in Microsoft's microsoft-pdb repository (cvinfo.h).
#include "backend/codeview.h"

#include "backend/metadata.h"
#include "base/hash.h"
#include "base/hash_index.h"

#include <cstring>

namespace uc::be {

namespace {

enum : u32 { SUB_SYMBOLS = 0xF1, SUB_LINES = 0xF2, SUB_STRINGS = 0xF3, SUB_FILES = 0xF4 };
enum : u16 {
    S_FRAMEPROC = 0x1012, S_OBJNAME = 0x1101, S_THUNK32 = 0x1102, S_COMPILE3 = 0x113C, S_LPROC32_ID = 0x1146, S_GPROC32_ID = 0x1147,
    S_PROC_ID_END = 0x114F,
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

struct Writer {
    const Module* m;
    const Codegen* cg;
    Arena* arena;
    DebugSymbols* out;
    Array<File> files;
    HashIndex file_index;  // by path
    u32 files_size;
    u32* file_of_scope;    // by metadata node: an entry of `files` plus one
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
void put_place(Writer* w, u32 symbol) {
    DebugPiece* piece = &w->out->pieces.last();
    w->out->relocs.push(DebugReloc{w->out->bytes.count - piece->first, symbol});
    piece->reloc_count++;
    put32(w, 0);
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

// The file's whole path. Windows paths are tidied as LLVM does it, by their text alone: backslashes, and
// no "\.\", "\x\..\" or "\\" in them.
Str full_path(Arena* arena, Str folder, Str name) {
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
    file.path = full_path(w->arena, folder, name);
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

// A function's name with the namespaces and classes around it: N::S::f
Str qualified_name(Writer* w, Str name, u32 scope) {
    // The scopes are named from the inside out: the text is written from its end.
    u64 room = name.len;
    Str parts[64];  // plain-data-ok: only the first `count` are read
    u32 count = 0;
    while (scope && count < 64) {
        Str line = md_line(w->m, scope);
        Str part = {}, tag = {}, kind = md_kind(line);
        scope = 0;
        MdField field = {};
        for (u64 at = 0; md_next(line, &at, &field);) {
            if (str_eq(field.name, str_lit("name"))) part = field.value;
            else if (str_eq(field.name, str_lit("scope"))) scope = md_ref(field.value);
            else if (str_eq(field.name, str_lit("tag"))) tag = field.value;
        }
        if (str_eq(kind, str_lit("DICompileUnit")) || str_eq(kind, str_lit("DIFile"))) break;
        if (!part.len && str_eq(kind, str_lit("DINamespace"))) part = str_lit("`anonymous namespace'");
        if (!part.len && str_eq(kind, str_lit("DICompositeType")) && !str_eq(tag, str_lit("DW_TAG_array_type"))) part = str_lit("<unnamed-tag>");
        if (!part.len) continue;
        part = md_string(w->arena, part);
        parts[count++] = part;
        room += part.len + 2;
    }
    if (!count) return name;
    char* text = push_array<char>(w->arena, room);
    u64 len = 0;
    while (count-- > 0) {
        memcpy(text + len, parts[count].data, parts[count].len);
        len += parts[count].len;
        text[len++] = ':';
        text[len++] = ':';
    }
    memcpy(text + len, name.data, name.len);
    return Str{text, room};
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
    if (name.len) {
        name = qualified_name(w, md_string(w->arena, name), scope);
    } else {
        name = symbol_name(m, f.symbol);
        if (name.len && name.data[0] == 1) name = Str{name.data + 1, name.len - 1};
    }

    begin_piece(w, f.symbol);
    u32 symbols = begin_subsection(w, SUB_SYMBOLS);
    if (md_has_flag(flags, str_lit("DIFlagThunk"))) {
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
    put32(w, 0);  // (its type: none yet)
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
    put_compiler(w);
    for (const FunctionCode& code : cg->functions) put_function(w, code);
    begin_piece(w, 0);
    put_files(w);
    end_piece(w);
}

}  // namespace uc::be
