// Test tool: loads Windows x64 COFF objects on Linux x86-64 and runs them.
//
//   ucc-objrun [--entry <symbol>] <a.obj> [<b.obj> ...] [-- <program arguments>]
//
// The objects are placed in one block of memory as a linker would place them (COMDAT sections
// chosen once, sections ordered by name so that .CRT$XC* and .tls$* are contiguous), relocated,
// and the names they leave undefined are bound to a stand-in C runtime (objrun_runtime.cpp) whose
// functions take their arguments the Windows way. The initializers in .CRT$XI* and .CRT$XC* run,
// then main(argc, argv, envp), and its result is the exit status. With --entry the function named
// is called instead, as `int f(void)`, and its result is printed on a line.
//
// So an object LLVM made and an object our backend made run the same way, on a machine with no
// Windows and no linker, and can be compared (tests/conformance/conformance.py's backend suites).
//
// Exit status 120: the objects could not be loaded (a malformed object, an undefined or twice
// defined symbol, a relocation we do not apply); 121: the program needed what the stand-in runtime
// does not have (a C++ throw). Our own messages go to stderr and start with "ucc-objrun:". A
// program that faults has the function it was in named there, and then dies by the same signal.
//
// What is not here: .pdata and .xdata are loaded but nothing unwinds through them, so no C++ or
// structured exception is caught; there is one thread; imports from DLLs resolve to the stand-in
// runtime or to another object given on the command line.
#include "objrun.h"

#include <cstdio>

#if !UC_OBJRUN_SUPPORTED

int main() {
    fprintf(stderr, "ucc-objrun: runs on Linux x86-64 only (elsewhere, link the objects and run the program)\n");
    return uc::OBJRUN_REFUSED;
}

#else

#include "base/arena.h"
#include "base/hash.h"

#include <algorithm>
#include <asm/prctl.h>
#include <csignal>
#include <cstdlib>
#include <cstring>
#include <sys/mman.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <unistd.h>

using namespace uc;

// Where the kernel returns to after a signal handler: the rt_sigreturn system call.
__asm__(R"(
    .pushsection .text
    .globl uc_objrun_sigreturn
    .type uc_objrun_sigreturn, @function
uc_objrun_sigreturn:
    mov $15, %eax
    syscall
    .size uc_objrun_sigreturn, .-uc_objrun_sigreturn
    .popsection
)");
extern "C" void uc_objrun_sigreturn();

namespace {

// rt_sigaction's argument, as the kernel lays it out.
struct KernelAction {
    void (*handler)(int, siginfo_t*, void*);
    unsigned long flags;
    void (*restorer)();
    unsigned long mask;
};
UC_ASSERT_PLAIN_DATA(KernelAction);
constexpr unsigned long KERNEL_SA_RESTORER = 0x04000000;

// ---- the COFF object format -------------------------------------------------------------------

constexpr u16 MACHINE_AMD64 = 0x8664;
constexpr u32 SCN_LNK_INFO = 0x200, SCN_LNK_REMOVE = 0x800, SCN_LNK_COMDAT = 0x1000, SCN_UNINITIALIZED = 0x80,
              SCN_LNK_NRELOC_OVFL = 0x01000000, SCN_MEM_DISCARDABLE = 0x02000000;
constexpr u8 CLASS_EXTERNAL = 2, CLASS_STATIC = 3, CLASS_LABEL = 6, CLASS_WEAK_EXTERNAL = 105;
constexpr u8 COMDAT_NODUPLICATES = 1, COMDAT_ASSOCIATIVE = 5, COMDAT_LARGEST = 6;
constexpr u16 REL_ABSOLUTE = 0, REL_ADDR64 = 1, REL_ADDR32NB = 3, REL_REL32 = 4, REL_REL32_5 = 9,
              REL_SECTION = 10, REL_SECREL = 11;
constexpr u32 SECTION_HEADER_SIZE = 40, RELOCATION_SIZE = 10;

struct Object {
    const char* path;
    const u8* data;
    u64 size;
    const u8* section_headers;
    const u8* symbols;
    const char* strings;
    u64 strings_size;
    u32 section_count;
    u32 symbol_count;
    u32 symbol_size;    // 18, or 20 in a "bigobj"
    u32 first_section;  // where its section 1 is in State::sections
};
UC_ASSERT_PLAIN_DATA(Object);

struct Section {
    Str name;
    u32 object;
    u32 flags;
    u32 size;
    u32 align;
    u32 raw_offset;  // 0: no bytes in the file (zero-filled)
    u32 reloc_offset;
    u32 reloc_count;
    u32 suffix_at;   // where the '$' is in the name, or its length
    u32 associated;  // an associative COMDAT: the section it lives and dies with (index + 1)
    bool live;
    bool tls;
    u64 address;
};
UC_ASSERT_PLAIN_DATA(Section);

struct Symbol {
    Str name;
    u32 value;
    i32 section;  // 1-based; 0 undefined (or common, with its size in value); -1 absolute; -2 debug
    u8 storage;
    u8 aux;
};
UC_ASSERT_PLAIN_DATA(Symbol);

enum GlobalKind : u32 { GLOBAL_UNDEFINED = 0, GLOBAL_SECTION, GLOBAL_COMMON, GLOBAL_PLACED, GLOBAL_RESOLVING };

// A name with external linkage, across every object.
struct Global {
    Str name;
    u64 address;
    u32 kind;
    u32 section;      // GLOBAL_SECTION: index in State::sections
    u32 value;        // its offset in the section, or a common's size
    u32 weak_object;  // an undefined weak external's fallback: the object (index + 1) and its symbol there
    u32 weak_symbol;
};
UC_ASSERT_PLAIN_DATA(Global);

struct State {
    Arena arena;
    Object* objects;
    u32 object_count;
    Section* sections;
    u32 section_count;
    Global* globals;
    u32 global_count;
    u32* global_table;  // open addressing: index + 1
    u32 global_table_mask;
    u8* image;
    u64 image_size;
    u64 image_used;
    u64 tls_begin;
    u64 tls_end;
    u32 errors;
};
UC_ASSERT_PLAIN_DATA(State);

State g;

u16 read16(const u8* p) { u16 v; memcpy(&v, p, 2); return v; }  // plain-data-ok: memcpy fills it
u32 read32(const u8* p) { u32 v; memcpy(&v, p, 4); return v; }  // plain-data-ok: memcpy fills it
u64 read64(const u8* p) { u64 v; memcpy(&v, p, 8); return v; }  // plain-data-ok: memcpy fills it

[[noreturn]] void refuse() { _exit(OBJRUN_REFUSED); }

#define REFUSE(...)                              \
    do {                                         \
        fprintf(stderr, "ucc-objrun: " __VA_ARGS__); \
        fputc('\n', stderr);                     \
        fflush(stderr);                          \
        refuse();                                \
    } while (0)

Str string_at(const Object* o, u32 offset) {
    if (offset >= o->strings_size) REFUSE("%s: a name is outside the string table", o->path);
    const char* s = o->strings + offset;
    return Str{s, strnlen(s, o->strings_size - offset)};
}

Symbol read_symbol(const Object* o, u32 index) {
    if (index >= o->symbol_count) REFUSE("%s: symbol %u of %u", o->path, index, o->symbol_count);
    const u8* p = o->symbols + u64{index} * o->symbol_size;
    Symbol s = {};
    s.name = read32(p) == 0 ? string_at(o, read32(p + 4)) : Str{reinterpret_cast<const char*>(p), strnlen(reinterpret_cast<const char*>(p), 8)};
    s.value = read32(p + 8);
    if (o->symbol_size == 20) {
        s.section = static_cast<i32>(read32(p + 12));
        s.storage = p[18];
        s.aux = p[19];
    } else {
        u16 n = read16(p + 12);
        s.section = n >= 0xFFFE ? static_cast<i32>(n) - 0x10000 : n;
        s.storage = p[16];
        s.aux = p[17];
    }
    return s;
}

Section* section_of(const Object* o, i32 number) {
    if (number < 1 || static_cast<u32>(number) > o->section_count) REFUSE("%s: section %d of %u", o->path, number, o->section_count);
    return &g.sections[o->first_section + static_cast<u32>(number) - 1];
}

void read_object(Object* o, const char* path) {
    FILE* f = fopen(path, "rb");
    if (!f) REFUSE("cannot open %s", path);
    fseek(f, 0, SEEK_END);
    long size = ftell(f);
    fseek(f, 0, SEEK_SET);
    u8* data = push_array<u8>(&g.arena, static_cast<u64>(size < 0 ? 0 : size) + 1);
    u64 got = fread(data, 1, static_cast<u64>(size < 0 ? 0 : size), f);
    fclose(f);
    if (size < 20 || got != static_cast<u64>(size)) REFUSE("cannot read %s", path);
    o->path = path;
    o->data = data;
    o->size = got;

    u64 symbol_table = 0, headers = 0;
    bool big = read16(data) == 0 && read16(data + 2) == 0xFFFF && got >= 56 && read16(data + 4) >= 2;
    if (big) {
        if (read16(data + 6) != MACHINE_AMD64) REFUSE("%s: not an x64 object", path);
        o->section_count = read32(data + 44);
        symbol_table = read32(data + 48);
        o->symbol_count = read32(data + 52);
        o->symbol_size = 20;
        headers = 56;
    } else {
        if (read16(data) != MACHINE_AMD64) REFUSE("%s: not an x64 COFF object (machine 0x%x)", path, read16(data));
        o->section_count = read16(data + 2);
        symbol_table = read32(data + 8);
        o->symbol_count = read32(data + 12);
        o->symbol_size = 18;
        headers = 20 + u64{read16(data + 16)};
    }
    u64 strings = symbol_table + u64{o->symbol_count} * o->symbol_size;
    if (headers + u64{o->section_count} * SECTION_HEADER_SIZE > got || strings + 4 > got) REFUSE("%s: truncated", path);
    o->section_headers = data + headers;
    o->symbols = data + symbol_table;
    o->strings = reinterpret_cast<const char*>(data + strings);
    o->strings_size = min_of<u64>(read32(data + strings), got - strings);
}

void read_sections(u32 object_index) {
    Object* o = &g.objects[object_index];
    for (u32 i = 0; i < o->section_count; i++) {
        const u8* h = o->section_headers + u64{i} * SECTION_HEADER_SIZE;
        Section* s = &g.sections[o->first_section + i];
        const char* short_name = reinterpret_cast<const char*>(h);
        s->name = short_name[0] == '/' ? string_at(o, static_cast<u32>(strtoul(short_name + 1, nullptr, 10))) : Str{short_name, strnlen(short_name, 8)};
        s->object = object_index;
        s->flags = read32(h + 36);
        s->size = read32(h + 16);
        s->raw_offset = (s->flags & SCN_UNINITIALIZED) ? 0 : read32(h + 20);
        s->reloc_offset = read32(h + 24);
        s->reloc_count = read16(h + 32);
        u32 align_bits = (s->flags >> 20) & 15;
        s->align = align_bits ? 1u << (align_bits - 1) : 16;
        if (s->raw_offset && u64{s->raw_offset} + s->size > o->size) REFUSE("%s: section %.*s is outside the file", o->path, static_cast<int>(s->name.len), s->name.data);
        if ((s->flags & SCN_LNK_NRELOC_OVFL) && s->reloc_count == 0xFFFF) {
            // (More relocations than the field holds: the first entry has the count, itself included.)
            if (u64{s->reloc_offset} + RELOCATION_SIZE > o->size) REFUSE("%s: truncated", o->path);
            s->reloc_count = read32(o->data + s->reloc_offset) - 1;
            s->reloc_offset += RELOCATION_SIZE;
        }
        if (u64{s->reloc_offset} + u64{s->reloc_count} * RELOCATION_SIZE > o->size) REFUSE("%s: relocations outside the file", o->path);
        s->suffix_at = static_cast<u32>(s->name.len);
        for (u32 c = 0; c < s->name.len; c++) {
            if (s->name.data[c] == '$') {
                s->suffix_at = c;
                break;
            }
        }
        // Debug information, linker directives and what the linker is told to drop are not part of the program.
        s->live = (s->flags & (SCN_LNK_INFO | SCN_LNK_REMOVE | SCN_MEM_DISCARDABLE)) == 0;
        s->tls = s->suffix_at == 4 && memcmp(s->name.data, ".tls", 4) == 0;
    }
}

// ---- names with external linkage ---------------------------------------------------------------

u32 global_find(Str name, bool add) {
    u64 slot = hash_str(name) & g.global_table_mask;
    for (;; slot = (slot + 1) & g.global_table_mask) {
        u32 at = g.global_table[slot];
        if (at == 0) break;
        if (str_eq(g.globals[at - 1].name, name)) return at - 1;
    }
    if (!add) return ~0u;
    if (g.global_count >= g.global_table_mask / 2) REFUSE("too many symbols");
    g.globals[g.global_count].name = name;
    g.global_table[slot] = ++g.global_count;
    return g.global_count - 1;
}

void print_name(Str name) { fwrite(name.data, 1, name.len, stderr); }

// Every external definition, and which copy of each COMDAT section stays.
void define_symbols(u32 object_index) {
    Object* o = &g.objects[object_index];
    Section* pending = nullptr;  // a COMDAT section whose own symbol was read: the next symbol in it names it
    u8 pending_selection = 0;
    for (u32 i = 0; i < o->symbol_count; i++) {
        Symbol s = read_symbol(o, i);
        u32 index = i;
        i += s.aux;
        if (s.section > 0 && s.storage == CLASS_STATIC && s.value == 0 && s.aux >= 1 && (section_of(o, s.section)->flags & SCN_LNK_COMDAT) &&
            str_eq(s.name, section_of(o, s.section)->name)) {
            const u8* aux = o->symbols + u64{index + 1} * o->symbol_size;
            u8 selection = aux[14];
            Section* section = section_of(o, s.section);
            if (selection == COMDAT_ASSOCIATIVE) {
                u32 number = read16(aux + 12) | (o->symbol_size == 20 ? u32{read16(aux + 16)} << 16 : 0);
                section->associated = static_cast<u32>(section_of(o, static_cast<i32>(number)) - g.sections) + 1;
            } else {
                pending = section;
                pending_selection = selection;
            }
            continue;
        }
        if (s.storage == CLASS_WEAK_EXTERNAL && s.section == 0 && s.aux >= 1) {
            Global* global = &g.globals[global_find(s.name, true)];
            if (global->kind == GLOBAL_UNDEFINED && global->weak_object == 0) {
                global->weak_object = object_index + 1;
                global->weak_symbol = read32(o->symbols + u64{index + 1} * o->symbol_size);
            }
            continue;
        }
        if (s.section <= 0) {
            if (s.storage == CLASS_EXTERNAL && s.section == 0) {
                Global* global = &g.globals[global_find(s.name, true)];
                if (s.value != 0 && (global->kind == GLOBAL_UNDEFINED || (global->kind == GLOBAL_COMMON && global->value < s.value))) {
                    global->kind = GLOBAL_COMMON;
                    global->value = s.value;
                }
            }
            continue;
        }
        Section* section = section_of(o, s.section);
        bool leader = pending == section;
        if (leader) pending = nullptr;
        if (s.storage != CLASS_EXTERNAL) continue;
        if (!section->live) continue;
        Global* global = &g.globals[global_find(s.name, true)];
        bool defined = global->kind == GLOBAL_SECTION && g.sections[global->section].live;
        if (defined && leader && pending_selection != COMDAT_NODUPLICATES) {
            // The copy an earlier object brought stays, unless the largest is asked for and this one is larger.
            Section* kept = &g.sections[global->section];
            if (pending_selection == COMDAT_LARGEST && section->size > kept->size) {
                kept->live = false;
            } else {
                section->live = false;
                continue;
            }
        } else if (defined) {
            fprintf(stderr, "ucc-objrun: defined twice: ");
            print_name(s.name);
            fprintf(stderr, " (%s and %s)\n", g.objects[g.sections[global->section].object].path, o->path);
            g.errors++;
            continue;
        }
        global->kind = GLOBAL_SECTION;
        global->section = static_cast<u32>(section - g.sections);
        global->value = s.value;
    }
}

// ---- placing ------------------------------------------------------------------------------------

u64 image_push(u64 size, u64 align) {
    u64 at = align_up(g.image_used, align);
    if (at + size > g.image_size) REFUSE("the image is full");
    g.image_used = at + size;
    return reinterpret_cast<u64>(g.image) + at;
}

// As a linker orders them: by name up to the '$', then by what follows it, then as they came.
bool section_before(u32 a, u32 b) {
    const Section* x = &g.sections[a];
    const Section* y = &g.sections[b];
    if (x->tls != y->tls) return x->tls;
    int c = memcmp(x->name.data, y->name.data, min_of(x->suffix_at, y->suffix_at));
    if (c == 0 && x->suffix_at != y->suffix_at) c = x->suffix_at < y->suffix_at ? -1 : 1;
    if (c != 0) return c < 0;
    u64 xs = x->name.len - x->suffix_at, ys = y->name.len - y->suffix_at;
    c = memcmp(x->name.data + x->suffix_at, y->name.data + y->suffix_at, min_of(xs, ys));
    if (c == 0 && xs != ys) c = xs < ys ? -1 : 1;
    if (c != 0) return c < 0;
    return a < b;
}

const RtSymbol* runtime_find(Str name) {
    u32 count = 0;
    const RtSymbol* table = rt_symbols(&count);
    for (u32 i = 0; i < count; i++) {
        if (str_eq(str_from_cstr(table[i].name), name)) return &table[i];
    }
    return nullptr;
}

u64 symbol_address(const Object* o, u32 index, bool* ok, u32 depth = 0);

// Where a name with external linkage is, or 0 with *ok cleared.
u64 global_address(u32 index, bool* ok, u32 depth = 0) {
    Global* global = &g.globals[index];
    if (global->kind == GLOBAL_PLACED) return global->address;
    if (global->kind == GLOBAL_SECTION && g.sections[global->section].live) return g.sections[global->section].address + global->value;
    if (global->kind == GLOBAL_RESOLVING || depth > 8) {
        *ok = false;
        return 0;
    }
    u64 address = 0;
    bool found = true;
    if (global->kind == GLOBAL_COMMON) {
        address = image_push(global->value, 16);
    } else if (const RtSymbol* rt = runtime_find(global->name); rt && rt->kind != RT_TLS) {
        if (rt->kind == RT_FUNCTION) {
            // The function is far from the image: "jmp [rip+0]" and its address, which a call's 32 bits reach.
            address = image_push(16, 16);
            u8* stub = reinterpret_cast<u8*>(address);
            const u8 jump[6] = {0xFF, 0x25, 0, 0, 0, 0};
            memcpy(stub, jump, 6);
            memcpy(stub + 6, &rt->host, 8);
        } else {
            address = image_push(rt->size, 16);
            memcpy(reinterpret_cast<void*>(address), rt->host, rt->size);
            if (rt->placed) *rt->placed = reinterpret_cast<void*>(address);
        }
    } else if (str_eq(global->name, str_lit("__ImageBase"))) {
        address = reinterpret_cast<u64>(g.image);
    } else if (global->name.len > 6 && memcmp(global->name.data, "__imp_", 6) == 0) {
        // What a DLL would export: a pointer to it, as the import table has.
        global->kind = GLOBAL_RESOLVING;
        u32 target = global_find(Str{global->name.data + 6, global->name.len - 6}, false);
        u64 pointee = 0;
        if (target != ~0u) {
            pointee = global_address(target, &found, depth + 1);
        } else if (const RtSymbol* imported = runtime_find(Str{global->name.data + 6, global->name.len - 6}); imported && imported->kind == RT_FUNCTION) {
            pointee = reinterpret_cast<u64>(imported->host);
        } else {
            found = false;
        }
        address = image_push(8, 8);
        memcpy(reinterpret_cast<void*>(address), &pointee, 8);
    } else if (global->weak_object) {
        global->kind = GLOBAL_RESOLVING;
        address = symbol_address(&g.objects[global->weak_object - 1], global->weak_symbol, &found, depth + 1);
    } else {
        found = false;
    }
    if (!found) {
        global->kind = GLOBAL_UNDEFINED;
        *ok = false;
        return 0;
    }
    global->kind = GLOBAL_PLACED;
    global->address = address;
    return address;
}

u64 symbol_address(const Object* o, u32 index, bool* ok, u32 depth) {
    Symbol s = read_symbol(o, index);
    if (s.storage == CLASS_EXTERNAL || s.storage == CLASS_WEAK_EXTERNAL) {
        if (s.section == -1) return s.value;
        return global_address(global_find(s.name, true), ok, depth);
    }
    if (s.section == -1) return s.value;
    if (s.section <= 0 || !section_of(o, s.section)->live) {
        *ok = false;
        return 0;
    }
    return section_of(o, s.section)->address + s.value;
}

void relocate(const Section* section) {
    const Object* o = &g.objects[section->object];
    u64 base = reinterpret_cast<u64>(g.image);
    for (u32 i = 0; i < section->reloc_count; i++) {
        const u8* r = o->data + section->reloc_offset + u64{i} * RELOCATION_SIZE;
        u32 offset = read32(r), symbol = read32(r + 4);
        u16 type = read16(r + 8);
        if (type == REL_ABSOLUTE) continue;
        u32 width = type == REL_ADDR64 ? 8 : type == REL_SECTION ? 2 : 4;
        if (u64{offset} + width > section->size) REFUSE("%s: a relocation outside %.*s", o->path, static_cast<int>(section->name.len), section->name.data);
        bool ok = true;
        u64 target = symbol_address(o, symbol, &ok);
        if (!ok) {
            Symbol s = read_symbol(o, symbol);
            if (g.errors < 50) {
                fprintf(stderr, "ucc-objrun: undefined symbol: ");
                print_name(s.name);
                fprintf(stderr, " (%s)\n", o->path);
            }
            g.errors++;
            continue;
        }
        u8* at = reinterpret_cast<u8*>(section->address) + offset;
        if (type == REL_ADDR64) {
            u64 v = read64(at) + target;
            memcpy(at, &v, 8);
        } else if (type == REL_ADDR32NB) {
            u32 v = read32(at) + static_cast<u32>(target - base);
            memcpy(at, &v, 4);
        } else if (type >= REL_REL32 && type <= REL_REL32_5) {
            u64 next = section->address + offset + 4 + (type - REL_REL32);
            i64 v = static_cast<i64>(static_cast<i32>(read32(at))) + static_cast<i64>(target - next);
            if (v != static_cast<i32>(v)) REFUSE("%s: a 32-bit relocation does not reach its target", o->path);
            i32 narrow = static_cast<i32>(v);
            memcpy(at, &narrow, 4);
        } else if (type == REL_SECREL) {
            // (Only thread-locals are asked for by their place in a section here: the block is one section.)
            if (target < g.tls_begin || target > g.tls_end) REFUSE("%s: a section-relative relocation outside thread-local data", o->path);
            u32 v = read32(at) + static_cast<u32>(target - g.tls_begin);
            memcpy(at, &v, 4);
        } else {
            REFUSE("%s: relocation type %u is not one we apply", o->path, type);
        }
    }
}

// ---- faults -------------------------------------------------------------------------------------

// The symbol at or before `address`, for the message a fault gets.
void describe(u64 address, char* out, u64 out_size) {
    u64 best = 0;
    Str best_name = {};
    const char* best_path = "";
    for (u32 oi = 0; oi < g.object_count; oi++) {
        const Object* o = &g.objects[oi];
        for (u32 i = 0; i < o->symbol_count; i++) {
            Symbol s = read_symbol(o, i);
            i += s.aux;
            if (s.section <= 0 || (s.storage != CLASS_EXTERNAL && s.storage != CLASS_STATIC && s.storage != CLASS_LABEL)) continue;
            const Section* section = section_of(o, s.section);
            if (!section->live || str_eq(s.name, section->name)) continue;
            u64 at = section->address + s.value;
            if (at <= address && at >= best && address < section->address + max_of<u64>(section->size, 1)) {
                best = at;
                best_name = s.name;
                best_path = o->path;
            }
        }
    }
    u64 image = reinterpret_cast<u64>(g.image);
    if (best_name.len) {
        snprintf(out, out_size, "%.*s+0x%llx (%s)", static_cast<int>(best_name.len), best_name.data, static_cast<unsigned long long>(address - best), best_path);
    } else if (address >= image && address < image + g.image_used) {
        snprintf(out, out_size, "the image at +0x%llx", static_cast<unsigned long long>(address - image));
    } else {
        snprintf(out, out_size, "the runtime (or nowhere)");
    }
}

void on_fault(int signal_number, siginfo_t* info, void* context) {
    const ucontext_t* uc_context = static_cast<const ucontext_t*>(context);
    u64 rip = static_cast<u64>(uc_context->uc_mcontext.gregs[REG_RIP]);
    char where[600] = {};
    describe(rip, where, sizeof(where));
    char line[800] = {};
    const char* name = signal_number == SIGSEGV ? "SIGSEGV" : signal_number == SIGILL ? "SIGILL" : signal_number == SIGFPE ? "SIGFPE" : signal_number == SIGBUS ? "SIGBUS" : "SIGTRAP";
    int n = 0;
    if (signal_number == SIGSEGV || signal_number == SIGBUS) {
        u64 address = reinterpret_cast<u64>(info->si_addr);
        u64 image = reinterpret_cast<u64>(g.image);
        if (address >= image && address < image + g.image_size) {
            n = snprintf(line, sizeof(line), "ucc-objrun: %s in %s, touching the image at +0x%llx\n", name, where, static_cast<unsigned long long>(address - image));
        } else {
            n = snprintf(line, sizeof(line), "ucc-objrun: %s in %s, touching %s\n", name, where, address < 4096 ? "a null pointer" : "memory outside the image");
        }
    } else {
        n = snprintf(line, sizeof(line), "ucc-objrun: %s in %s\n", name, where);
    }
    fflush(stdout);
    if (n > 0 && write(2, line, static_cast<u64>(n)) < 0) n = 0;
    // (Installed for one delivery: returning faults again, and the program ends by this signal.)
}

u8 g_fault_stack[64 * 1024];
u64 g_teb[1024];        // what gs points at on Windows: thread-local storage is found through it
u64 g_tls_slots[64];

}  // namespace

int main(int argc, char** argv, char** envp) {
    const char* entry_name = nullptr;
    int first_object = 1;
    while (first_object < argc && argv[first_object][0] == '-') {
        if (strcmp(argv[first_object], "--entry") == 0 && first_object + 1 < argc) {
            entry_name = argv[first_object + 1];
            first_object += 2;
        } else {
            first_object = argc;
        }
    }
    int end_of_objects = first_object;
    while (end_of_objects < argc && strcmp(argv[end_of_objects], "--") != 0) end_of_objects++;
    if (end_of_objects == first_object) {
        fprintf(stderr, "usage: ucc-objrun [--entry <symbol>] <a.obj> [<b.obj> ...] [-- <program arguments>]\n");
        return OBJRUN_REFUSED;
    }
    if (!arena_init(&g.arena, {.reserve_size = gigabytes(16), .name = "ucc-objrun"})) REFUSE("cannot reserve memory");
    rt_init();

    g.object_count = static_cast<u32>(end_of_objects - first_object);
    g.objects = push_array_zero<Object>(&g.arena, g.object_count);
    u64 symbol_total = 64;
    for (u32 i = 0; i < g.object_count; i++) {
        read_object(&g.objects[i], argv[first_object + static_cast<int>(i)]);
        g.objects[i].first_section = g.section_count;
        g.section_count += g.objects[i].section_count;
        symbol_total += g.objects[i].symbol_count;
    }
    g.sections = push_array_zero<Section>(&g.arena, g.section_count);
    g.globals = push_array_zero<Global>(&g.arena, symbol_total * 2);
    u64 table_size = next_pow2(symbol_total * 4);
    g.global_table = push_array_zero<u32>(&g.arena, table_size);
    g.global_table_mask = static_cast<u32>(table_size - 1);
    for (u32 i = 0; i < g.object_count; i++) read_sections(i);
    for (u32 i = 0; i < g.object_count; i++) define_symbols(i);
    if (g.errors) refuse();
    // (An associative section goes where the section it names went; chains are short.)
    for (u32 pass = 0; pass < 8; pass++) {
        for (u32 i = 0; i < g.section_count; i++) {
            if (g.sections[i].associated && !g.sections[g.sections[i].associated - 1].live) g.sections[i].live = false;
        }
    }

    // The image: the thread-local block first (the runtime's own thread-locals, then .tls$*), then
    // every other section, then what resolving adds (commons, the runtime's data, stubs, import slots).
    u32* order = push_array<u32>(&g.arena, g.section_count);
    u32 live_count = 0;
    u64 need = 4096;
    for (u32 i = 0; i < g.section_count; i++) {
        if (!g.sections[i].live) continue;
        order[live_count++] = i;
        need += u64{g.sections[i].size} + g.sections[i].align;
    }
    std::sort(order, order + live_count, section_before);
    u32 rt_count = 0;
    const RtSymbol* rt_table = rt_symbols(&rt_count);
    for (u32 i = 0; i < rt_count; i++) need += u64{rt_table[i].size} + 32;
    for (u32 i = 0; i < g.global_count; i++) need += 32 + (g.globals[i].kind == GLOBAL_COMMON ? u64{g.globals[i].value} + 16 : 0);
    g.image_size = align_up(need, 65536);
    if (g.image_size > gigabytes(1)) REFUSE("the objects are too large to place within reach of 32-bit relocations");
    // Below 4 GB when that is free (as the tool's own heap is: build.py links it at a fixed low address): old C
    // that keeps a pointer in an int, by calling malloc or memset undeclared, then runs as its author's machine
    // ran it. The address is also the same every run, so a program that prints one prints the same twice.
    void* image = mmap(reinterpret_cast<void*>(0x40000000ull), g.image_size, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0);
    if (image == MAP_FAILED) image = mmap(nullptr, g.image_size, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS | MAP_32BIT, -1, 0);
    if (image == MAP_FAILED) image = mmap(nullptr, g.image_size, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (image == MAP_FAILED) REFUSE("cannot map %llu bytes of executable memory", static_cast<unsigned long long>(g.image_size));
    g.image = static_cast<u8*>(image);

    g.tls_begin = image_push(0, 64);
    for (u32 i = 0; i < rt_count; i++) {
        if (rt_table[i].kind != RT_TLS) continue;
        u64 address = image_push(rt_table[i].size, 16);
        memcpy(reinterpret_cast<void*>(address), rt_table[i].host, rt_table[i].size);
        if (rt_table[i].placed) *rt_table[i].placed = reinterpret_cast<void*>(address);
        Global* global = &g.globals[global_find(str_from_cstr(rt_table[i].name), true)];
        if (global->kind == GLOBAL_UNDEFINED) {
            global->kind = GLOBAL_PLACED;
            global->address = address;
        }
    }
    bool in_tls = true;
    for (u32 i = 0; i < live_count; i++) {
        Section* s = &g.sections[order[i]];
        if (in_tls && !s->tls) {
            g.tls_end = image_push(0, 1);
            in_tls = false;
            image_push(0, 4096);
        }
        s->address = image_push(s->size, s->align);
        if (s->raw_offset) memcpy(reinterpret_cast<void*>(s->address), g.objects[s->object].data + s->raw_offset, s->size);
    }
    if (in_tls) g.tls_end = image_push(0, 1);
    for (u32 i = 0; i < live_count; i++) relocate(&g.sections[order[i]]);

    RtStart start = {};
    bool ok = true;
    u32 entry = ~0u;
    if (entry_name) {
        entry = global_find(str_from_cstr(entry_name), false);
        start.entry_is_plain = true;
    } else {
        entry = global_find(str_lit("main"), false);
        entry_name = "main";
    }
    u64 entry_address = entry == ~0u ? 0 : global_address(entry, &ok);
    if (entry == ~0u || !ok) {
        fprintf(stderr, "ucc-objrun: undefined symbol: %s (the entry)\n", entry_name);
        g.errors++;
    }
    if (g.errors) refuse();
    start.entry = reinterpret_cast<void*>(entry_address);

    // The initializers, in the order their sections were placed: .CRT$XI* (C), .CRT$XC* (C++), and
    // .CRT$XD* (the dynamic initializers of thread-locals, which the main thread runs before main).
    u64* inits = push_array<u64>(&g.arena, g.image_used / 8 + 1);
    u32 init_count = 0;
    for (u32 pass = 0; pass < 3; pass++) {
        const char* prefix = pass == 0 ? ".CRT$XI" : pass == 1 ? ".CRT$XC" : ".CRT$XD";
        if (pass == 1) start.c_init_count = init_count;
        for (u32 i = 0; i < live_count; i++) {
            const Section* s = &g.sections[order[i]];
            if (s->name.len < 7 || memcmp(s->name.data, prefix, 7) != 0) continue;
            for (u32 at = 0; at + 8 <= s->size; at += 8) {
                u64 f = read64(reinterpret_cast<const u8*>(s->address) + at);
                if (f) inits[init_count++] = f;
            }
        }
    }
    start.c_inits = inits;
    start.cxx_inits = inits + start.c_init_count;
    start.cxx_init_count = init_count - start.c_init_count;
    start.tls_block = reinterpret_cast<void*>(g.tls_begin);
    start.argc = argc - end_of_objects - (end_of_objects < argc ? 1 : 0) + 1;
    // (The program's argv[0] is its first object; its own arguments follow the "--".)
    char** program_argv = push_array_zero<char*>(&g.arena, static_cast<u64>(start.argc) + 1);
    program_argv[0] = argv[first_object];
    for (int i = 1; i < start.argc; i++) program_argv[i] = argv[end_of_objects + i];
    start.argv = program_argv;
    start.envp = envp;

    // Windows code finds its thread-local block through gs: the block's address is in the array
    // at gs:[0x58], at _tls_index (0 here).
    g_tls_slots[0] = g.tls_begin;
    g_teb[0x30 / 8] = reinterpret_cast<u64>(g_teb);
    g_teb[0x58 / 8] = reinterpret_cast<u64>(g_tls_slots);
    if (syscall(SYS_arch_prctl, ARCH_SET_GS, g_teb) != 0) REFUSE("cannot set the gs base");

    // A program under test that crashes is an expected result, not something to keep a core file of (and
    // writing one for a process a sanitizer has given terabytes of address space can take minutes).
    prctl(PR_SET_DUMPABLE, 0);
    stack_t fault_stack = {};
    fault_stack.ss_sp = g_fault_stack;
    fault_stack.ss_size = sizeof(g_fault_stack);
    sigaltstack(&fault_stack, nullptr);
    // The handler is given to the kernel itself, not to sigaction: a sanitizer's runtime stands in front of
    // sigaction and may hold a fault's handler back for later, and a fault that is not handled at once
    // happens again without end. (So the kernel is also told how to return from it: uc_objrun_sigreturn.)
    KernelAction action = {};
    action.handler = on_fault;
    action.flags = SA_SIGINFO | SA_ONSTACK | SA_RESETHAND | KERNEL_SA_RESTORER;
    action.restorer = uc_objrun_sigreturn;
    for (int signal_number : {SIGSEGV, SIGILL, SIGFPE, SIGBUS, SIGTRAP}) syscall(SYS_rt_sigaction, signal_number, &action, nullptr, sizeof(action.mask));

    rt_run(start);
}

#endif
