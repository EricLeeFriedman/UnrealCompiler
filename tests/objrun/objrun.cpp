// Test tool: loads Windows x64 COFF objects on Linux x86-64 and runs them.
//
//   ucc-objrun [--entry <symbol>] <a.obj> [<b.obj> ...] [-- <program arguments>]
//
// A file that is not an object is read as a module of LLVM IR text and run by the backend's
// interpreter (src/backend/interp.h), in the same program as the objects: its variables are placed
// in the same memory, its functions are called through small thunks, and its names resolve as an
// object's do.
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
// does not have, or threw an exception nothing caught. Our own messages go to stderr and start with "ucc-objrun:". A
// program that faults has the function it was in named there, and then dies by the same signal.
//
// C++ and structured exceptions unwind through the objects' .pdata and .xdata (objrun_unwind.cpp).
//
// What is not here: there is one thread; the interpreter's functions are not unwound; imports from
// DLLs resolve to the stand-in runtime or to another object given on the command line.
#include "objrun.h"

#include <cstdio>

#if !UC_OBJRUN_SUPPORTED

int main() {
    fprintf(stderr, "ucc-objrun: runs on Linux x86-64 only (elsewhere, link the objects and run the program)\n");
    return uc::OBJRUN_REFUSED;
}

#else

#include "backend/coro.h"
#include "backend/interp.h"
#include "backend/ir_read.h"
#include "backend/ir_verify.h"
#include "base/arena.h"
#include "base/hash.h"
#include "base/thread_arenas.h"

#include <algorithm>
#include <asm/prctl.h>
#include <csignal>
#include <cstdlib>
#include <cstring>
#include <sys/mman.h>
#include <sys/prctl.h>
#include <sys/resource.h>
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
extern "C" void uc_rt_enter();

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

// The way into a function of the runtime. It is far from the image, so a call's 32 bits reach this stub instead,
// which goes there by way of uc_rt_enter, with r11 where that finds the address.
u64 runtime_stub(const RtSymbol* rt) {
    u64 address = image_push(32, 16);
    u8* stub = reinterpret_cast<u8*>(address);
    const u8 enter[13] = {0x4C, 0x8D, 0x1D, 9, 0, 0, 0, 0xFF, 0x25, 11, 0, 0, 0};  // lea r11, [rip+9]; jmp [rip+11]
    const u8 raw[6] = {0xFF, 0x25, 10, 0, 0, 0};                                   // jmp [rip+10]
    void (*enter_function)() = uc_rt_enter;
    if (rt->kind == RT_RAW) memcpy(stub, raw, sizeof(raw)); else memcpy(stub, enter, sizeof(enter));
    memcpy(stub + 16, &rt->host, 8);
    memcpy(stub + 24, &enter_function, 8);
    return address;
}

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
        if (rt->kind == RT_FUNCTION || rt->kind == RT_RAW) {
            address = runtime_stub(rt);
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
        } else if (const RtSymbol* imported = runtime_find(Str{global->name.data + 6, global->name.len - 6}); imported && (imported->kind == RT_FUNCTION || imported->kind == RT_RAW)) {
            pointee = runtime_stub(imported);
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

// ---- modules for the interpreter -----------------------------------------------------------------

struct IrModule {
    const char* path;
    be::Module module;
    be::InterpModule* im;
};
UC_ASSERT_PLAIN_DATA(IrModule);

IrModule* g_ir;
u32 g_ir_count;

bool file_is_object(const char* path) {
    FILE* f = fopen(path, "rb");
    if (!f) REFUSE("cannot open %s", path);
    u8 head[8] = {};
    u64 got = fread(head, 1, sizeof(head), f);
    fclose(f);
    return got >= 4 && (read16(head) == MACHINE_AMD64 || (read16(head) == 0 && read16(head + 2) == 0xFFFF));
}

// Reads and verifies the modules. Returns how many symbols they name.
u64 ir_read_modules() {
    u64 symbols = 0;
    u32 thunks = 0;
    for (u32 i = 0; i < g_ir_count; i++) {
        IrModule* ir = &g_ir[i];
        if (!be::module_init(&ir->module)) REFUSE("cannot reserve memory");
        Str text = be::read_file(&g.arena, ir->path);
        if (!text.data) REFUSE("cannot read %s", ir->path);
        be::ReadError read_error = {};
        if (!be::ir_read(&ir->module, text, &g.arena, &read_error)) {
            REFUSE("%s:%u:%u: the backend does not read this module: %s", ir->path, read_error.line, read_error.column, read_error.message);
        }
        be::VerifyError verify_error = {};
        if (!be::ir_verify(&ir->module, &g.arena, &verify_error)) REFUSE("%s: not a valid module: %s", ir->path, verify_error.message);
        be::CoroError coro_error = {};
        if (!be::coro_lower(&ir->module, &g.arena, &coro_error)) REFUSE("%s: a coroutine that is not split: %s", ir->path, coro_error.message);
        symbols += ir->module.symbols.count;
        thunks += ir->module.functions.count - 1;
    }
    if (!be::interp_init(g_ir_count, thunks)) REFUSE("cannot reserve memory");
    u32 first_thunk = 0;
    for (u32 i = 0; i < g_ir_count; i++) {
        g_ir[i].im = be::interp_module_init(i, &g_ir[i].module, g_ir[i].path, first_thunk);
        first_thunk += g_ir[i].module.functions.count - 1;
    }
    return symbols;
}

// Bytes of the image the modules take.
u64 ir_image_need() {
    u64 need = 0;
    for (u32 i = 0; i < g_ir_count; i++) {
        const be::Module* m = &g_ir[i].module;
        need += u64{m->functions.count} * be::INTERP_THUNK_SIZE + u64{m->symbols.count} * 48;
        for (u32 v = 1; v < m->variables.count; v++) need += m->variables.data[v].size + 64;
    }
    return need;
}

bool ir_is_local(const be::Symbol& symbol) {
    return symbol.linkage == be::L_PRIVATE || symbol.linkage == be::L_INTERNAL || symbol.linkage == be::L_APPENDING ||
           symbol.linkage == be::L_AVAILABLE_EXTERNALLY;
}

// The module's own definition of `symbol` is at `address`, unless the name already has one.
void ir_define(IrModule* ir, u32 symbol, u64 address) {
    const be::Symbol& s = ir->module.symbols.data[symbol];
    if (ir_is_local(s)) {
        ir->im->symbol_address[symbol] = address;
        return;
    }
    Global* global = &g.globals[global_find(be::symbol_name(&ir->module, symbol), true)];
    // (The first definition of a name stays, as with COMDAT sections: the module then uses that one too.
    // Two that may not be merged are an error; `weak_symbol` marks a placed one as such.)
    bool only_one = s.linkage == be::L_EXTERNAL && !s.comdat;
    if (global->kind == GLOBAL_PLACED || (global->kind == GLOBAL_SECTION && g.sections[global->section].live)) {
        if (only_one && (global->kind == GLOBAL_SECTION || global->weak_symbol == ~0u)) {
            fprintf(stderr, "ucc-objrun: defined twice: ");
            print_name(global->name);
            fprintf(stderr, " (%s)\n", ir->path);
            g.errors++;
        }
        return;
    }
    global->kind = GLOBAL_PLACED;
    global->address = address;
    if (only_one) global->weak_symbol = ~0u;
    ir->im->symbol_address[symbol] = address;
}

u64 ir_variable_align(IrModule* ir, const be::Symbol& s) {
    u64 align = s.align_log2_plus1 ? u64{1} << (s.align_log2_plus1 - 1) : be::type_align(&ir->module, s.type);
    return max_of<u64>(align, 8);
}

// The modules' variables: thread-local ones when `tls`, in the thread-local block, else the others.
void ir_place_variables(bool tls) {
    for (u32 i = 0; i < g_ir_count; i++) {
        IrModule* ir = &g_ir[i];
        be::Module* m = &ir->module;
        for (u32 v = 1; v < m->variables.count; v++) {
            const be::Variable& variable = m->variables.data[v];
            const be::Symbol& s = m->symbols.data[variable.symbol];
            if (!(s.flags & be::SF_DEFINED) || (s.tls != be::TLS_NONE) != tls) continue;
            u64 address = image_push(max_of<u64>(variable.size, 1), ir_variable_align(ir, s));
            if (!variable.zero) memcpy(reinterpret_cast<void*>(address), m->data.data + variable.data, variable.size);
            ir_define(ir, variable.symbol, address);
        }
    }
}

// The modules' functions (a thunk each) and aliases.
void ir_place_functions() {
    be::Interp* interp = be::interp();
    interp->thunk_base = image_push(u64{interp->thunk_count} * be::INTERP_THUNK_SIZE + 16, 16);
    for (u32 t = 0; t < interp->thunk_count; t++) be::interp_write_thunk(t);
    for (u32 i = 0; i < g_ir_count; i++) {
        IrModule* ir = &g_ir[i];
        be::Module* m = &ir->module;
        for (u32 f = 1; f < m->functions.count; f++) {
            ir_define(ir, m->functions.data[f].symbol, interp->thunk_base + u64{ir->im->first_thunk + f - 1} * be::INTERP_THUNK_SIZE);
        }
    }
}

// What the interpreter asks when a module names a symbol it has no address for yet.
u64 ir_resolve(be::InterpModule* im, u32 symbol) {
    be::Module* m = im->m;
    const be::Symbol& s = m->symbols.data[symbol];
    Str name = be::symbol_name(m, symbol);
    if (s.kind == be::SYM_ALIAS) return be::interp_const_address(im, s.body);
    bool ok = !ir_is_local(s);
    u64 address = ok ? global_address(global_find(name, true), &ok) : 0;
    if (!ok) {
        if (s.linkage == be::L_EXTERN_WEAK) return 0;
        fflush(stdout);
        fprintf(stderr, "ucc-objrun: undefined symbol: ");
        print_name(name);
        fprintf(stderr, " (%s)\n", im->path);
        fflush(stderr);
        refuse();
    }
    return address;
}

u64 ir_symbol_address(be::InterpModule* im, u32 symbol) {
    if (!im->symbol_address[symbol]) im->symbol_address[symbol] = ir_resolve(im, symbol);
    return im->symbol_address[symbol];
}

// Aliases get their names, and the addresses in the variables' initializers are filled in.
void ir_link() {
    for (u32 i = 0; i < g_ir_count; i++) {
        IrModule* ir = &g_ir[i];
        be::Module* m = &ir->module;
        for (u32 s = 1; s < m->symbols.count; s++) {
            if (m->symbols.data[s].kind == be::SYM_ALIAS) ir_define(ir, s, be::interp_const_address(ir->im, m->symbols.data[s].body));
        }
    }
    for (u32 i = 0; i < g_ir_count; i++) {
        IrModule* ir = &g_ir[i];
        be::Module* m = &ir->module;
        for (u32 v = 1; v < m->variables.count; v++) {
            const be::Variable& variable = m->variables.data[v];
            const be::Symbol& s = m->symbols.data[variable.symbol];
            // (Not for a variable another object's definition stands in for.)
            if (!(s.flags & be::SF_DEFINED) || !ir->im->symbol_address[variable.symbol]) continue;
            if (!ir_is_local(s) && g.globals[global_find(be::symbol_name(m, variable.symbol), true)].address != ir->im->symbol_address[variable.symbol]) continue;
            u8* bytes = reinterpret_cast<u8*>(ir->im->symbol_address[variable.symbol]);
            for (u32 r = 0; r < variable.reloc_count; r++) {
                const be::Reloc& reloc = m->relocs.data[variable.first_reloc + r];
                if (reloc.symbol & be::RELOC_RARE) {
                    const be::RareReloc& rare = m->rare_relocs.data[reloc.symbol & ~be::RELOC_RARE];
                    u64 value = be::interp_addr_value(ir->im, rare.addr);
                    memcpy(bytes + reloc.offset, &value, rare.size);
                } else {
                    u64 value = ir_symbol_address(ir->im, reloc.symbol) + static_cast<u64>(reloc.addend);
                    memcpy(bytes + reloc.offset, &value, 8);
                }
            }
        }
    }
}

struct IrInit {
    u64 function;
    u32 priority;
    u32 order;
};
UC_ASSERT_PLAIN_DATA(IrInit);

// The functions llvm.global_ctors lists, by priority: appended to `inits`.
u32 ir_initializers(u64* inits, u32 count) {
    IrInit* found = push_array<IrInit>(&g.arena, g.image_used / 24 + 1);
    u32 found_count = 0;
    for (u32 i = 0; i < g_ir_count; i++) {
        IrModule* ir = &g_ir[i];
        be::Module* m = &ir->module;
        for (u32 v = 1; v < m->variables.count; v++) {
            const be::Variable& variable = m->variables.data[v];
            const be::Symbol& symbol = m->symbols.data[variable.symbol];
            Str section = strtab_get(&m->strings, symbol.section);
            if (symbol.section && section.len >= 7 && memcmp(section.data, ".CRT$X", 6) == 0 && (section.data[6] == 'C' || section.data[6] == 'D')) {
                // Pointers the program itself put among the initializers: .CRT$XC*, or .CRT$XD* (the dynamic
                // initializers of thread-locals, which the main thread runs after the others).
                const u8* pointers = reinterpret_cast<const u8*>(ir->im->symbol_address[variable.symbol]);
                for (u64 at = 0; at + 8 <= variable.size; at += 8) {
                    IrInit init = {read64(pointers + at), section.data[6] == 'D' ? 0x20000u : 65535u, (i << 24) | found_count};
                    if (init.function) found[found_count++] = init;
                }
                continue;
            }
            if (!str_eq(be::symbol_name(m, variable.symbol), str_lit("llvm.global_ctors"))) continue;
            const u8* bytes = reinterpret_cast<const u8*>(ir->im->symbol_address[variable.symbol]);
            // ({ i32 priority, ptr function, ptr data } each.)
            for (u64 at = 0; at + 24 <= variable.size; at += 24) {
                // (Within a module LLVM puts those with no data to belong to first: theirs is the section that is no COMDAT.)
                IrInit init = {read64(bytes + at + 8), read32(bytes + at), (i << 24) | (read64(bytes + at + 16) ? 1u << 23 : 0) | found_count};
                if (init.function) found[found_count++] = init;
            }
        }
    }
    std::sort(found, found + found_count, [](const IrInit& x, const IrInit& y) { return x.priority != y.priority ? x.priority < y.priority : x.order < y.order; });
    for (u32 i = 0; i < found_count; i++) inits[count++] = found[i].function;
    return count;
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
    } else if (be::interp()->running_module && (address < image || address >= image + g.image_used)) {
        // The interpreter's own code, at work on a function of a module.
        const IrModule* ir = &g_ir[be::interp()->running_module - 1];
        Str name = be::symbol_name(&g_ir[be::interp()->running_module - 1].module, ir->module.functions.data[be::interp()->running_function].symbol);
        snprintf(out, out_size, "%.*s+0x0 (%s, interpreted)", static_cast<int>(name.len), name.data, ir->path);
    } else if (address >= image && address < image + g.image_used) {
        snprintf(out, out_size, "the image at +0x%llx", static_cast<unsigned long long>(address - image));
    } else {
        snprintf(out, out_size, "the runtime (or nowhere)");
    }
}

// Reports a fault nothing took and ends the program by its signal.
void fault_unhandled(int signal_number, u64 rip, u64 address) {
    char where[600] = {};
    describe(rip, where, sizeof(where));
    char line[800] = {};
    const char* name = signal_number == SIGSEGV ? "SIGSEGV" : signal_number == SIGILL ? "SIGILL" : signal_number == SIGFPE ? "SIGFPE" : signal_number == SIGBUS ? "SIGBUS" : "SIGTRAP";
    int n = 0;
    if (signal_number == SIGSEGV || signal_number == SIGBUS) {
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
    // (Asked for with the default action. In the signal handler it is held until the handler returns.)
    KernelAction action = {};
    syscall(SYS_rt_sigaction, signal_number, &action, nullptr, sizeof(action.mask));
    raise(signal_number);
}

u64 g_stack_top;       // about where the main thread's stack begins
u64 g_stack_size;      // the most it may take
u32 g_function_count;  // entries of .pdata

// A fault becomes the exception Windows would raise: its registers are put on the program's own stack and
// the program goes on in rt_fault. Not when the stack itself is what ran out, or when no code could take it.
void on_fault(int signal_number, siginfo_t* info, void* context) {
    ucontext_t* uc_context = static_cast<ucontext_t*>(context);
    greg_t* registers = uc_context->uc_mcontext.gregs;
    u64 rip = static_cast<u64>(registers[REG_RIP]), rsp = static_cast<u64>(registers[REG_RSP]);
    bool memory = signal_number == SIGSEGV || signal_number == SIGBUS;
    u64 address = memory ? reinterpret_cast<u64>(info->si_addr) : 0;
    bool overflow = memory && address < g_stack_top && g_stack_top - address < g_stack_size + megabytes(16);
    if (!g_function_count || overflow || rsp >= g_stack_top || g_stack_top - rsp > gigabytes(2)) {
        fault_unhandled(signal_number, rip, address);
        return;
    }
    // (128 bytes below rsp belong to the runner's own functions, where the fault may be.)
    u64 at = (rsp - 128 - sizeof(RtFault)) & ~u64{63};
    RtFault* fault = reinterpret_cast<RtFault*>(at);
    memset(fault, 0, sizeof(*fault));
    fault->signal_number = signal_number;
    fault->integer = info->si_code == FPE_INTDIV || info->si_code == FPE_INTOVF;
    u64 error = static_cast<u64>(registers[REG_ERR]);
    fault->access = error & 16 ? 8 : error & 2 ? 1 : 0;
    // (An address that is not canonical gives no address: Windows then says all ones.)
    fault->address = memory && info->si_code == SI_KERNEL ? ~u64{0} : address;
    WinContext* c = &fault->context;
    const int order[16] = {REG_RAX, REG_RCX, REG_RDX, REG_RBX, REG_RSP, REG_RBP, REG_RSI, REG_RDI, REG_R8, REG_R9, REG_R10, REG_R11, REG_R12, REG_R13, REG_R14, REG_R15};
    for (u32 i = 0; i < 16; i++) c->gpr[i] = static_cast<u64>(registers[order[i]]);
    c->rip = rip;
    c->flags = 0x10000F;
    c->eflags = static_cast<u32>(registers[REG_EFL]);
    c->mxcsr = uc_context->uc_mcontext.fpregs->mxcsr;
    memcpy(c->xmm, uc_context->uc_mcontext.fpregs->_xmm, sizeof(c->xmm));
    registers[REG_RDI] = static_cast<greg_t>(at);
    registers[REG_RSP] = static_cast<greg_t>(at - 8);  // (as after a call)
    registers[REG_RIP] = reinterpret_cast<greg_t>(rt_fault);
    registers[REG_EFL] &= ~static_cast<greg_t>(0x400);
}

// The entries of every live .pdata section, sorted by address.
RuntimeFunction* function_table(u32* count) {
    u64 size = 0;
    for (u32 i = 0; i < g.section_count; i++) {
        const Section* s = &g.sections[i];
        if (s->live && s->suffix_at == 6 && memcmp(s->name.data, ".pdata", 6) == 0) size += s->size;
    }
    RuntimeFunction* table = push_array<RuntimeFunction>(&g.arena, size / sizeof(RuntimeFunction) + 1);
    u32 n = 0;
    for (u32 i = 0; i < g.section_count; i++) {
        const Section* s = &g.sections[i];
        if (!s->live || s->suffix_at != 6 || memcmp(s->name.data, ".pdata", 6) != 0) continue;
        u32 here = s->size / static_cast<u32>(sizeof(RuntimeFunction));
        memcpy(&table[n], reinterpret_cast<const void*>(s->address), u64{here} * sizeof(RuntimeFunction));
        n += here;
    }
    std::sort(table, table + n, [](const RuntimeFunction& x, const RuntimeFunction& y) { return x.begin < y.begin; });
    *count = n;
    return table;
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
    if (!arena_init(&g.arena, {.reserve_size = gigabytes(16), .name = "ucc-objrun"}) || !thread_arenas_init()) REFUSE("cannot reserve memory");
    rt_init();

    // Each file is an object, or a module for the interpreter.
    u32 file_count = static_cast<u32>(end_of_objects - first_object);
    g.objects = push_array_zero<Object>(&g.arena, file_count);
    g_ir = push_array_zero<IrModule>(&g.arena, file_count);
    u64 symbol_total = 64;
    for (u32 i = 0; i < file_count; i++) {
        const char* path = argv[first_object + static_cast<int>(i)];
        if (!file_is_object(path)) {
            g_ir[g_ir_count++].path = path;
            continue;
        }
        Object* o = &g.objects[g.object_count++];
        read_object(o, path);
        o->first_section = g.section_count;
        g.section_count += o->section_count;
        symbol_total += o->symbol_count;
    }
    if (g_ir_count) {
        // An interpreted call takes a frame of the interpreter's own on this thread's stack, so a program that
        // recurses deeply needs far more of it than its compiled form. The main thread's limit is fixed when a
        // process starts: raise it and start again.
        const rlim_t want = gigabytes(1);
        rlimit limit = {};
        if (getrlimit(RLIMIT_STACK, &limit) == 0 && limit.rlim_cur != RLIM_INFINITY && limit.rlim_cur < want &&
            (limit.rlim_max == RLIM_INFINITY || limit.rlim_max >= want)) {
            limit.rlim_cur = want;
            if (setrlimit(RLIMIT_STACK, &limit) == 0) execv("/proc/self/exe", argv);
        }
        symbol_total += ir_read_modules();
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
    for (u32 i = 0; i < g.global_count; i++) need += 64 + (g.globals[i].kind == GLOBAL_COMMON ? u64{g.globals[i].value} + 16 : 0);
    need += ir_image_need() + CXX_DATA_SIZE;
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
    ir_place_variables(true);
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
    if (in_tls) {
        g.tls_end = image_push(0, 1);
        image_push(0, 4096);
    }
    if (g_ir_count) {
        be::interp()->resolve = ir_resolve;
        be::interp()->gs_base = reinterpret_cast<u64>(g_teb);
        ir_place_variables(false);
        ir_place_functions();
    }
    for (u32 i = 0; i < live_count; i++) relocate(&g.sections[order[i]]);
    if (g_ir_count) ir_link();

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
    if (g_ir_count) init_count = ir_initializers(inits, init_count);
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

    start.cxx_data = reinterpret_cast<u8*>(image_push(CXX_DATA_SIZE, 16));
    start.image = reinterpret_cast<u64>(g.image);
    start.image_end = start.image + g.image_used;
    start.functions = function_table(&start.function_count);
    start.describe = describe;
    start.fault_unhandled = fault_unhandled;
    g_function_count = start.function_count;
    g_stack_top = reinterpret_cast<u64>(argv);
    rlimit stack_limit = {};
    bool limited = getrlimit(RLIMIT_STACK, &stack_limit) == 0 && stack_limit.rlim_cur != RLIM_INFINITY;
    g_stack_size = limited ? stack_limit.rlim_cur : megabytes(8);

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
    action.flags = SA_SIGINFO | SA_ONSTACK | KERNEL_SA_RESTORER;
    action.restorer = uc_objrun_sigreturn;
    for (int signal_number : {SIGSEGV, SIGILL, SIGFPE, SIGBUS, SIGTRAP}) syscall(SYS_rt_sigaction, signal_number, &action, nullptr, sizeof(action.mask));

    rt_run(start);
}

#endif
