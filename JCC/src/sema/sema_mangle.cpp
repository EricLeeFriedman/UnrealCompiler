// Microsoft C++ name mangling for x64, as cl.exe and clang-cl write the names of functions and
// variables in object files: "?f@S@N@@QEBAHH@Z" for "int N::S::f(int) const".
//
// A name is "?", the entity's own name, the names of what it is inside from the innermost out,
// "@", and then what it is: for a function its kind, calling convention, return type and
// parameter types; for a variable its storage and type. A name or a parameter type written
// before is written again as one digit, its place among the first ten.
//
// What is mangled so far: functions and variables, the members of class templates'
// specializations and function templates' specializations, with built-in types, pointers,
// references, classes, enums, pointers to functions and to arrays. Anything else (a variable
// template, a member pointer, anything inside a function) is not mangled: sema_mangle says so,
// and nothing is guessed.
#include "sema/sema_internal.h"

#include <cstdio>
#include <cstring>

namespace uc {

namespace {

struct Mangler {
    Sema* s;
    Arena* out;
    Str names[10];       // the names written so far, for back-references
    u32 name_insts[10];  // of each, the template instance it is the name of (0: none), so one comes again without being written again
    u32 name_count;
    QualType types[10];  // the parameter types written so far that take more than one character
    u32 type_count;
    u32 inst;            // the instance the declaration being named is a member of, or 0
    bool auto_value;     // the template argument being written is for a parameter declared "auto"
    bool auto_inside;    // ... or "auto*", "auto&" or "auto C::*"
    bool of_function;    // that argument is one of a function template
    Str literal_suffix;  // the suffix of the literal operator template being named
    // A thunk's name (sema_mangle_thunk): what is written in place of the function's access
    // letter, and the function whose type is written after it.
    Str thunk_access;
    u32 thunk_sig;
    u32 thunk_sig_inst;
    u32 closure_home;    // the function whose name is being written for a lambda in its own signature (0: none)
    u32 part_home;       // the function whose name is being written as part of another name (0: none): see put_file_mark
    bool unmarked;       // the text a program reads (a type descriptor's string, typeid's name) as clang writes it
};

void put(Mangler* m, char c) { *static_cast<char*>(arena_push(m->out, 1, 1)) = c; }

void put(Mangler* m, Str text) {
    if (text.len != 0) std::memcpy(arena_push(m->out, text.len, 1), text.data, text.len);
}

// Puts "$$J0" after the "@@" that ends the name of the function written from `from` on.
static bool mark_c_overload(Mangler* m, u64 from) {
    const u64 end = arena_pos(m->out);
    for (u64 i = from; i + 1 < end; ++i) {
        if (m->out->base[i] != '@' || m->out->base[i + 1] != '@') continue;
        arena_push(m->out, 4, 1);
        std::memmove(m->out->base + i + 6, m->out->base + i + 2, end - i - 2);
        std::memcpy(m->out->base + i + 2, "$$J0", 4);
        return true;
    }
    return false;
}

// A name: the digit of its earlier mention, or the name and "@".
void put_name(Mangler* m, Str name) {
    for (u32 i = 0; i < m->name_count; ++i) {
        if (str_eq(m->names[i], name)) {
            put(m, static_cast<char>('0' + i));
            return;
        }
    }
    if (m->name_count < 10) {
        m->name_insts[m->name_count] = 0;
        m->names[m->name_count++] = name;
    }
    put(m, name);
    put(m, '@');
}

bool put_template_name(Mangler* m, u32 name, u32 inst, bool is_function);

}  // namespace

// What `type` is an array of or a pointer to, through any number of each; or `type` itself. Canonical.
static Type held_type(Sema* s, QualType type) {
    Type c = canonical_type(s, type);
    while (c.kind == TypeKind::Array || c.kind == TypeKind::Pointer) c = canonical_type(s, c.a);
    return c;
}

// "<unnamed-type-Table>", from the name of what is declared with the unnamed type, on Sema::arena.
static Str unnamed_type_text(Sema* s, u32 name) {
    const Str prefix = str_lit("<unnamed-type-");
    const Str var = ident_text(s, name);
    const u64 length = prefix.len + var.len + 1;
    char* text = static_cast<char*>(arena_push(&s->arena, length, 1));
    std::memcpy(text, prefix.data, prefix.len);
    std::memcpy(text + prefix.len, var.data, var.len);
    text[length - 1] = '>';
    return Str{text, length};
}

// The name clang gives a class with no name that a declaration after it is declared with,
// "struct { ... } ParallelSetup;" in a class: "<unnamed-type-ParallelSetup>". Empty if there
// is none.
Str unnamed_type_name(Sema* s, u32 cls, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[cls];
    if (d.name != 0 || d.kind != DeclKind::Class || (d.flags & (kDeclTemplated | kDeclTypedefName))) return Str{};
    // (A class's member, or one in a namespace, which has no linkage: it and what is declared
    // with it are this file's alone, internal. One in a function, "struct { ... }
    // DetermineContent;", is named by its variable too: put_local_home says where.)
    bool local = (d.flags & kDeclLocal) != 0 && p->scopes.data[d.scope].kind != ScopeKind::Class;
    // (Or a namespace's, "static struct { ... } GCache;": internal, named alike.)
    bool in_namespace = p->scopes.data[d.scope].kind == ScopeKind::Namespace;
    if (p->scopes.data[d.scope].kind != ScopeKind::Class && !local && !in_namespace) return Str{};
    const u32 own = tag_key(s, cls);
    for (u32 x = d.next, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].next, ++steps) {
        const Decl& xd = p->decls.data[x];
        // (Or a typedef of a pointer to it, "typedef struct { ... } *BP;". Not of an array: below.)
        if (xd.kind != DeclKind::Field && xd.kind != DeclKind::Var && xd.kind != DeclKind::Typedef) continue;
        if (xd.name == 0 || xd.name >= kNameSpecial) continue;
        QualType type = decl_type(s, x, local ? inst : 0);
        if (type == 0 || is_unresolved(s, type)) continue;
        // (A typedef of an array of it names nothing: a variable declared after does.)
        if (xd.kind == DeclKind::Typedef && canonical_type(s, type).kind != TypeKind::Pointer) continue;
        // (Of it, or an array of it or a pointer to it: "struct { ... } Table[4];".)
        const Type tc = held_type(s, type);
        if (tc.kind != TypeKind::Record || tag_key(s, tc.a) != own) continue;
        return unnamed_type_text(s, xd.name);
    }
    if (local || in_namespace) return Str{};
    // An anonymous union or struct, "union { struct { ... } Video; };": "<unnamed-type-$S" and
    // which of the class's anonymous ones it is, from 1. (Clang counts them in the order it
    // names them, through the file: the same where they are the first named, and such a
    // name is used only in this file's functions that are inline.)
    u32 owner = p->scopes.data[d.scope].owner;
    u32 number = 0;
    for (u32 x = owner != 0 ? p->decls.data[owner].first_child : 0; x != 0; x = p->decls.data[x].next) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::Class || xd.name != 0 || (xd.flags & kDeclTypedefName)) continue;
        bool declared = false;
        for (u32 y = xd.next, steps = 0; y != 0 && steps < 64 && !declared; y = p->decls.data[y].next, ++steps) {
            const Decl& yd = p->decls.data[y];
            if (yd.kind != DeclKind::Field || yd.name == 0) continue;
            QualType type = decl_type(s, y, 0);
            if (type == 0 || is_unresolved(s, type)) continue;
            const Type tc = held_type(s, type);
            declared = tc.kind == TypeKind::Record && (canonical(s, type_record(s, tc.a, tc.d)) & ~kQualMask) == (canonical(s, type_record(s, x, 0)) & ~kQualMask);
        }
        if (declared) continue;
        ++number;
        if (x == cls) break;
    }
    if (number == 0) return Str{};
    char* text = static_cast<char*>(arena_push(&s->arena, 32, 1));
    int len = std::snprintf(text, 32, "<unnamed-type-$S%u>", number);
    return Str{text, static_cast<u64>(len)};
}

// The name cl.exe gives an enum with no name that a variable or a member is declared with after it,
// "enum { A } g;" at namespace scope or in a class: "<unnamed-type-g>" (not the first
// enumerator's). Empty if there is none.
Str unnamed_enum_variable_name(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[cls];
    if (d.name != 0 || d.kind != DeclKind::Enum || (d.flags & (kDeclTemplated | kDeclLocal))) return Str{};
    for (u32 x = d.next, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].next, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::Field && xd.kind != DeclKind::Var) continue;
        if (xd.name == 0 || xd.name >= kNameSpecial) continue;
        QualType type = decl_type(s, x, 0);
        if (type == 0 || is_unresolved(s, type)) continue;
        const Type tc = held_type(s, type);
        if (tc.kind != TypeKind::Enum || tc.a != cls || tc.d != 0) continue;
        return unnamed_type_text(s, xd.name);
    }
    return Str{};
}

namespace {

// The names of scope `sc` and those around it, innermost first, and the "@" that ends them.
// `inst` is the instance they are read in: a class template among the scopes is then the
// specialization that instance is of, named with its arguments. False for anything inside a
// function, an unnamed namespace, or a template that `inst` has no arguments for.
bool put_local_home(Mangler* m, u32 cls, u32 inst);

// clang's xxh3_64bits (XXH3, 64 bits, seed 0, the default secret), which names an unnamed
// namespace after the main file: "?A0x" and the low 32 bits of this of the file's name.
const u8 kXxh3Secret[192] = {
    0xb8, 0xfe, 0x6c, 0x39, 0x23, 0xa4, 0x4b, 0xbe, 0x7c, 0x01, 0x81, 0x2c, 0xf7, 0x21, 0xad, 0x1c,
    0xde, 0xd4, 0x6d, 0xe9, 0x83, 0x90, 0x97, 0xdb, 0x72, 0x40, 0xa4, 0xa4, 0xb7, 0xb3, 0x67, 0x1f,
    0xcb, 0x79, 0xe6, 0x4e, 0xcc, 0xc0, 0xe5, 0x78, 0x82, 0x5a, 0xd0, 0x7d, 0xcc, 0xff, 0x72, 0x21,
    0xb8, 0x08, 0x46, 0x74, 0xf7, 0x43, 0x24, 0x8e, 0xe0, 0x35, 0x90, 0xe6, 0x81, 0x3a, 0x26, 0x4c,
    0x3c, 0x28, 0x52, 0xbb, 0x91, 0xc3, 0x00, 0xcb, 0x88, 0xd0, 0x65, 0x8b, 0x1b, 0x53, 0x2e, 0xa3,
    0x71, 0x64, 0x48, 0x97, 0xa2, 0x0d, 0xf9, 0x4e, 0x38, 0x19, 0xef, 0x46, 0xa9, 0xde, 0xac, 0xd8,
    0xa8, 0xfa, 0x76, 0x3f, 0xe3, 0x9c, 0x34, 0x3f, 0xf9, 0xdc, 0xbb, 0xc7, 0xc7, 0x0b, 0x4f, 0x1d,
    0x8a, 0x51, 0xe0, 0x4b, 0xcd, 0xb4, 0x59, 0x31, 0xc8, 0x9f, 0x7e, 0xc9, 0xd9, 0x78, 0x73, 0x64,
    0xea, 0xc5, 0xac, 0x83, 0x34, 0xd3, 0xeb, 0xc3, 0xc5, 0x81, 0xa0, 0xff, 0xfa, 0x13, 0x63, 0xeb,
    0x17, 0x0d, 0xdd, 0x51, 0xb7, 0xf0, 0xda, 0x49, 0xd3, 0x16, 0x55, 0x26, 0x29, 0xd4, 0x68, 0x9e,
    0x2b, 0x16, 0xbe, 0x58, 0x7d, 0x47, 0xa1, 0xfc, 0x8f, 0xf8, 0xb8, 0xd1, 0x7a, 0xd0, 0x31, 0xce,
    0x45, 0xcb, 0x3a, 0x8f, 0x95, 0x16, 0x04, 0x28, 0xaf, 0xd7, 0xfb, 0xca, 0xbb, 0x4b, 0x40, 0x7e,
};
constexpr u64 kXxhPrime32_1 = 0x9E3779B1u;
constexpr u64 kXxhPrime32_2 = 0x85EBCA77u;
constexpr u64 kXxhPrime32_3 = 0xC2B2AE3Du;
constexpr u64 kXxhPrime64_1 = 0x9E3779B185EBCA87ull;
constexpr u64 kXxhPrime64_2 = 0xC2B2AE3D27D4EB4Full;
constexpr u64 kXxhPrime64_3 = 0x165667B19E3779F9ull;
constexpr u64 kXxhPrime64_4 = 0x85EBCA77C2B2AE63ull;
constexpr u64 kXxhPrime64_5 = 0x27D4EB2F165667C5ull;
constexpr u64 kXxhPrimeMx1 = 0x165667919E3779F9ull;
constexpr u64 kXxhPrimeMx2 = 0x9FB21C651E98DF25ull;

u64 xxh_rotl(u64 v, u32 r) { return (v << r) | (v >> (64 - r)); }
u64 xxh_swap64(u64 v) {
    u64 out = 0;
    for (u32 i = 0; i < 8; ++i) out = (out << 8) | ((v >> (8 * i)) & 0xFF);
    return out;
}
u64 xxh64_avalanche(u64 h) {
    h ^= h >> 33;
    h *= kXxhPrime64_2;
    h ^= h >> 29;
    h *= kXxhPrime64_3;
    return h ^ (h >> 32);
}
u64 xxh3_avalanche(u64 h) {
    h ^= h >> 37;
    h *= kXxhPrimeMx1;
    return h ^ (h >> 32);
}
u64 xxh3_mix16(const u8* in, const u8* secret) {
    return detail::hash_mum(detail::hash_read64(in) ^ detail::hash_read64(secret), detail::hash_read64(in + 8) ^ detail::hash_read64(secret + 8));
}
void xxh3_stripe(u64* acc, const u8* in, const u8* secret) {
    for (u32 i = 0; i < 8; ++i) {
        u64 value = detail::hash_read64(in + 8 * i);
        u64 key = value ^ detail::hash_read64(secret + 8 * i);
        acc[i ^ 1] += value;
        acc[i] += (key & 0xFFFFFFFFull) * (key >> 32);
    }
}
u64 xxh3_64(const u8* in, u64 len) {
    const u8* secret = kXxh3Secret;
    if (len == 0) return xxh64_avalanche(detail::hash_read64(secret + 56) ^ detail::hash_read64(secret + 64));
    if (len <= 3) {
        u32 combined = (u32{in[0]} << 16) | (u32{in[len >> 1]} << 24) | u32{in[len - 1]} | (static_cast<u32>(len) << 8);
        return xxh64_avalanche(u64{combined} ^ (detail::hash_read32(secret) ^ detail::hash_read32(secret + 4)));
    }
    if (len <= 8) {
        u64 joined = detail::hash_read32(in + len - 4) + (detail::hash_read32(in) << 32);
        u64 h = joined ^ (detail::hash_read64(secret + 8) ^ detail::hash_read64(secret + 16));
        h ^= xxh_rotl(h, 49) ^ xxh_rotl(h, 24);
        h *= kXxhPrimeMx2;
        h ^= (h >> 35) + len;
        h *= kXxhPrimeMx2;
        return h ^ (h >> 28);
    }
    if (len <= 16) {
        u64 lo = detail::hash_read64(in) ^ (detail::hash_read64(secret + 24) ^ detail::hash_read64(secret + 32));
        u64 hi = detail::hash_read64(in + len - 8) ^ (detail::hash_read64(secret + 40) ^ detail::hash_read64(secret + 48));
        return xxh3_avalanche(len + xxh_swap64(lo) + hi + detail::hash_mum(lo, hi));
    }
    u64 acc = len * kXxhPrime64_1;
    if (len <= 128) {
        if (len > 32) {
            if (len > 64) {
                if (len > 96) {
                    acc += xxh3_mix16(in + 48, secret + 96);
                    acc += xxh3_mix16(in + len - 64, secret + 112);
                }
                acc += xxh3_mix16(in + 32, secret + 64);
                acc += xxh3_mix16(in + len - 48, secret + 80);
            }
            acc += xxh3_mix16(in + 16, secret + 32);
            acc += xxh3_mix16(in + len - 32, secret + 48);
        }
        acc += xxh3_mix16(in, secret);
        acc += xxh3_mix16(in + len - 16, secret + 16);
        return xxh3_avalanche(acc);
    }
    if (len <= 240) {
        for (u32 i = 0; i < 8; ++i) acc += xxh3_mix16(in + 16 * i, secret + 16 * i);
        acc = xxh3_avalanche(acc);
        for (u64 i = 8; i < len / 16; ++i) acc += xxh3_mix16(in + 16 * i, secret + 16 * (i - 8) + 3);
        acc += xxh3_mix16(in + len - 16, secret + 136 - 17);
        return xxh3_avalanche(acc);
    }
    // (Longer: stripes of 64 bytes into eight lanes, scrambled after each block of 16.)
    u64 lanes[8] = {kXxhPrime32_3, kXxhPrime64_1, kXxhPrime64_2, kXxhPrime64_3, kXxhPrime64_4, kXxhPrime32_2, kXxhPrime64_5, kXxhPrime32_1};
    const u64 block = 64 * 16;
    u64 blocks = (len - 1) / block;
    for (u64 b = 0; b < blocks; ++b) {
        for (u32 n = 0; n < 16; ++n) xxh3_stripe(lanes, in + b * block + 64 * n, secret + 8 * n);
        for (u32 i = 0; i < 8; ++i) {
            u64 a = lanes[i];
            a ^= a >> 47;
            a ^= detail::hash_read64(secret + 192 - 64 + 8 * i);
            lanes[i] = a * kXxhPrime32_1;
        }
    }
    u64 stripes = ((len - 1) - block * blocks) / 64;
    for (u64 n = 0; n < stripes; ++n) xxh3_stripe(lanes, in + blocks * block + 64 * n, secret + 8 * n);
    xxh3_stripe(lanes, in + len - 64, secret + 192 - 64 - 7);
    u64 result = len * kXxhPrime64_1;
    for (u32 i = 0; i < 4; ++i) result += detail::hash_mum(lanes[2 * i] ^ detail::hash_read64(secret + 11 + 16 * i), lanes[2 * i + 1] ^ detail::hash_read64(secret + 11 + 16 * i + 8));
    return xxh3_avalanche(result);
}

// What tells this translation unit's names from another's, as an unnamed namespace is written:
// "?A0x" and clang's digits, the low 32 bits of xxh3_64 of the main file's name as it was given,
// in hexadecimal without leading zeros ("0" with no file). Type descriptors' names carry them,
// so typeid's names are clang's.
//
// It is also written in the name of a type that has no linkage: a lambda of a namespace's variable
// that is not inline, a class with no name in a namespace, a class or lambda in a static function.
// Another object file may have another type of the same name ("auto Sorted = [](...) {...};" in two
// files), and what is made for it, "Sort<lambda in Sorted>", its copy constructor, its tables, is
// in a comdat, of which the linker keeps one by its name. (clang makes all of that internal, so its
// names for these need nothing.)
void put_file_mark(Mangler* m) {
    const Parser* p = m->s->p;
    Str file = p->pp != nullptr ? p->pp->options.main_file : Str{};
    u32 digits = file.len != 0 ? static_cast<u32>(xxh3_64(reinterpret_cast<const u8*>(file.data), file.len)) : 0;
    put(m, str_lit("?A0x"));
    u32 shift = 28;
    while (shift != 0 && ((digits >> shift) & 15) == 0) shift -= 4;
    for (;; shift -= 4) {
        put(m, "0123456789ABCDEF"[(digits >> shift) & 15]);
        if (shift == 0) break;
    }
    put(m, '@');
}

// Whether scope `sc` is a namespace whose names another object file may have too: not in an
// unnamed one, whose names have the mark already.
void put_own_mark(Mangler* m) {
    if (!m->unmarked) put_file_mark(m);
}

bool shared_namespace(const Parser* p, u32 sc) {
    if (p->scopes.data[sc].kind != ScopeKind::Namespace) return false;
    for (u32 steps = 0; sc != 0 && p->scopes.data[sc].owner != 0 && steps < 64; ++steps) {
        const Decl& owner = p->decls.data[p->scopes.data[sc].owner];
        if (owner.name == kNameAnonNamespace) return false;
        sc = owner.scope;
    }
    return true;
}

bool declared_with(Sema* s, u32 decl, Kw word) {
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, decl, all, 16);
    for (u32 i = 0; i < count; ++i) {
        if (has_specifier(s, all[i], word)) return true;
    }
    return false;
}

// The declaration of the namespace of scope `sc` that `decl` is written in: where it is opened as a member of an inline namespace and
// from around that one, the one or the other. The first of the namespace where `decl` is 0.
static u32 namespace_written(const Parser* p, u32 sc, u32 decl) {
    for (u32 at = decl, steps = 0; at != 0 && steps < 256; at = p->decls.data[at].parent, ++steps) {
        if (p->decls.data[at].kind == DeclKind::Namespace && p->decls.data[at].own_scope == sc) return at;
    }
    return p->scopes.data[sc].owner;
}

// (`within`: what is named, declared in scope `sc`; 0 where that is not told.)
bool put_scopes(Mangler* m, u32 sc, u32 inst, u32 within) {
    Sema* s = m->s;
    const Parser* p = s->p;
    for (u32 steps = 0; sc != 0 && p->scopes.data[sc].parent != 0; ++steps) {
        const Scope& scope = p->scopes.data[sc];
        if (steps > 64 || scope.owner == 0) return false;
        if (scope.kind != ScopeKind::Namespace && scope.kind != ScopeKind::Class) return false;
        const u32 opened = scope.kind == ScopeKind::Namespace && (scope.reserved & kScopeOpenedAround) ? namespace_written(p, sc, within) : scope.owner;
        const Decl& owner = p->decls.data[opened];
        // (A class as its first declaration says, which is what another object file may have of it.)
        within = scope.kind == ScopeKind::Class ? tag_key(s, opened) : opened;
        if (owner.name == kNameAnonNamespace && scope.kind == ScopeKind::Namespace) {
            put_file_mark(m);
            sc = owner.scope;
            continue;
        }
        // (A class with no name that a typedef names, "typedef struct { void f(); } F;", by that name.)
        const bool by_typedef = owner.name == 0 && scope.kind == ScopeKind::Class && (owner.flags & kDeclTypedefName) != 0 && owner.target != 0 && owner.target < kNameSpecial &&
                                !(owner.flags & (kDeclTemplated | kDeclSpecialization));
        const u32 own_name = by_typedef ? owner.target : owner.name;
        if (own_name == 0 && scope.kind == ScopeKind::Class) {
            // A class with no name, named by what is declared with it.
            Str unnamed = unnamed_type_name(s, scope.owner, inst);
            if (unnamed.len == 0) return false;
            put_name(m, unnamed);
            if ((owner.flags & kDeclLocal) && p->scopes.data[owner.scope].kind != ScopeKind::Class) {
                // (Declared in a function: the function's name ends the scopes.)
                if (!put_local_home(m, tag_key(s, scope.owner), inst)) return false;
                put(m, '@');
                return true;
            }
            sc = owner.scope;
            if (shared_namespace(p, sc)) put_own_mark(m);
            continue;
        }
        if (own_name == 0 || own_name >= kNameSpecial) return false;
        if (scope.kind == ScopeKind::Class && (owner.flags & kDeclLocal) && p->scopes.data[owner.scope].kind != ScopeKind::Class) {
            // A class declared in a function: its name, then the function's, which ends the scopes.
            put_name(m, ident_text(s, own_name));
            if (!put_local_home(m, tag_key(s, scope.owner), inst)) return false;
            put(m, '@');
            return true;
        }
        if (scope.kind == ScopeKind::Class && (owner.flags & (kDeclTemplated | kDeclSpecialization))) {
            // The specialization: the instance, among `inst` and those around it, this class
            // is the pattern of.
            u32 cls_inst = 0;
            for (u32 i = inst; i != 0 && cls_inst == 0; i = s->insts.data[i].parent) {
                if (s->insts.data[i].pattern == scope.owner) cls_inst = i;
            }
            // (A member specialized for an instance a partial specialization makes is filed with the template's own.)
            for (u32 i = inst; i != 0 && cls_inst == 0; i = s->insts.data[i].parent) {
                const u32 tmpl = s->insts.data[i].tmpl;
                if (tmpl != 0 && p->decls.data[tmpl].kind == DeclKind::ClassTemplate && p->decls.data[tmpl].target == scope.owner) cls_inst = i;
            }
            // (A member of a class in an explicit specialization, "int A<int>::N::v = 1;", is asked for in no instance.)
            if (cls_inst == 0 && is_explicit_specialization(s, scope.owner)) cls_inst = specialization_inst(s, scope.owner);
            if (cls_inst == 0) return false;
            const Inst& in = s->insts.data[cls_inst];
            if (in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate || in.arg_count == 0) return false;
            if (!put_template_name(m, owner.name, cls_inst, false)) return false;
            inst = in.parent;
        } else {
            put_name(m, ident_text(s, own_name));
        }
        sc = owner.scope;
    }
    put(m, '@');
    return true;
}

// The names of what `decl` is declared inside.
bool put_scope(Mangler* m, u32 decl, u32 inst) { return put_scopes(m, m->s->p->decls.data[decl].scope, inst, decl); }

// 1 to 10 are the digits 0 to 9; other numbers are hexadecimal in the letters A to P, then
// "@". (This writes one with no sign: a floating number's bits.)
static void put_bits(Mangler* m, u64 n) {
    if (n >= 1 && n <= 10) {
        put(m, static_cast<char>('0' + (n - 1)));
        return;
    }
    char digits[16] = {};
    u32 count = 0;
    for (; n != 0; n >>= 4) digits[count++] = static_cast<char>('A' + (n & 15));
    if (count == 0) digits[count++] = 'A';  // zero
    while (count != 0) put(m, digits[--count]);
    put(m, '@');
}

// A negative number has "?" before it.
void put_number(Mangler* m, i64 value) {
    u64 n = static_cast<u64>(value);
    if (value < 0) {
        put(m, '?');
        n = 0 - n;
    }
    put_bits(m, n);
}

// A 128-bit number. One with its top bit set is written as a negative number, an unsigned one too, as clang writes it.
static void put_wide_number(Mangler* m, const Value& v) {
    u64 low = v.bits;
    u64 high = high_half(v);
    if (static_cast<i64>(high) < 0) {
        put(m, '?');
        low = 0 - low;
        high = ~high + (low == 0 ? 1 : 0);
    }
    if (high == 0) return put_bits(m, low);
    char digits[32] = {};
    u32 count = 0;
    for (; count < 16; low >>= 4) digits[count++] = static_cast<char>('A' + (low & 15));
    for (; high != 0; high >>= 4) digits[count++] = static_cast<char>('A' + (high & 15));
    while (count != 0) put(m, digits[--count]);
    put(m, '@');
}

// The number a template argument is.
static void put_arg_number(Mangler* m, const TArg& arg) {
    if (arg.reserved == kArgWide) {
        const u64* words = m->s->wide_args.data + 3 * arg.value;
        return put_wide_number(m, wide_number(words[0], words[1], words[2] != 0, arg.type));
    }
    if (arg.type != 0 && holds_uint128(m->s, arg.type)) return put_bits(m, arg.value);
    put_number(m, static_cast<i64>(arg.value));
}

// A floating number, `bits` as the evaluator holds it, a double: "A" and a float's bits, "B" and a double's, each as a number
// (-0.0 is not 0.0).
static void put_floating(Mangler* m, Builtin b, u64 bits) {
    if (b == Builtin::Float) {
        double wide = 0;
        std::memcpy(&wide, &bits, sizeof(wide));
        const float narrow = static_cast<float>(wide);
        u32 low = 0;
        std::memcpy(&low, &narrow, sizeof(low));
        bits = low;
    }
    put(m, b == Builtin::Float ? 'A' : 'B');
    put_bits(m, bits);
}

const char* builtin_code(Builtin b) {
    switch (b) {
        case Builtin::Void: return "X";
        case Builtin::Bool: return "_N";
        case Builtin::Char: return "D";
        case Builtin::SChar: return "C";
        case Builtin::UChar: return "E";
        case Builtin::WChar: return "_W";
        case Builtin::Char8: return "_Q";
        case Builtin::Char16: return "_S";
        case Builtin::Char32: return "_U";
        case Builtin::Short: return "F";
        case Builtin::UShort: return "G";
        case Builtin::Int: return "H";
        case Builtin::UInt: return "I";
        case Builtin::Long: return "J";
        case Builtin::ULong: return "K";
        case Builtin::LongLong: return "_J";
        case Builtin::ULongLong: return "_K";
        case Builtin::Int128: return "_L";
        case Builtin::UInt128: return "_M";
        case Builtin::Float: return "M";
        case Builtin::Double: return "N";
        case Builtin::LongDouble: return "O";
        case Builtin::NullPtr: return "$$T";
        default: return nullptr;
    }
}

// "A" for no qualifiers, "B" const, "C" volatile, "D" both.
char qualifier_code(u32 quals) { return static_cast<char>('A' + ((quals & kQualConst) ? 1 : 0) + ((quals & kQualVolatile) ? 2 : 0)); }

bool put_type(Mangler* m, QualType type, bool is_parameter);
bool put_function(Mangler* m, const Type& ft, bool special, u32 fn = 0, bool templated = false, bool in_type = false);
bool mangle_function(Mangler* m, u32 fn);
bool mangle_function_part(Mangler* m, u32 fn, u32 inst);
bool put_array_of_arrays(Mangler* m, QualType type);
bool scope_of_local(const Parser* p, u32 node, u32 var, u32 current, u32* opened, u32* found, u32 depth);

// The initializer of the first init-capture after token *tok, a lambda's "[" or an earlier one's name, "[x = f()]", or 0; *tok is moved to its name.
static u32 next_init_capture(const Parser* p, u32* tok) {
    u32 depth = 0;
    for (u32 at = *tok + 1; at < p->toks.count; ++at) {
        const Tok kind = p->toks.data[at].kind;
        if (kind == Tok::RSquare && depth == 0) break;
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++depth;
        if (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) --depth;
        const u32 decl = depth == 0 && kind == Tok::Identifier ? p->tok_ref.data[at] : 0;
        if (decl == 0 || p->decls.data[decl].kind != DeclKind::Var || p->decls.data[decl].tok != at || p->decls.data[decl].init == 0) continue;
        *tok = at;
        return p->decls.data[decl].init;
    }
    return 0;
}

// How many lambdas are written in the tree at `node` before the one at `lambda`, itself
// counted: *count is that when it is found. With `own`, not those inside another lambda,
// which are numbered in its body (nor the one at `lambda` if it is inside one). Each one counted is
// put on `all`, if given.
bool lambda_ordinal(const Parser* p, u32 node, u32 lambda, u32* count, u32 depth, bool own = false, Array<u32>* all = nullptr) {
    if (depth > 256) return false;
    for (u32 at = node; at != 0; at = p->nodes.data[at].next) {
        if (p->nodes.data[at].kind == NodeKind::Lambda) {
            // (Those that what it captures is made of come before it, "[x = [] {...}()] {...}".)
            u32 tok = p->nodes.data[at].tok;
            for (u32 init = next_init_capture(p, &tok); init != 0; init = next_init_capture(p, &tok)) {
                if (lambda_ordinal(p, init, lambda, count, depth + 1, own, all)) return true;
            }
            ++*count;
            if (all != nullptr) all->push(at);
        }
        if (at == lambda) return true;
        if (p->nodes.data[at].kind == NodeKind::Lambda) {
            // (Its parameters' default arguments, "[](F x, TFunctionRef<...> Filter = [](...) {...})",
            // are written where the lambda is, not in its body.)
            const Node& ln = p->nodes.data[at];
            u32 param = ln.ref;
            for (u32 i = 0; i < ln.op && param != 0; ++i, param = p->decls.data[param].next) {
                if (p->decls.data[param].kind == DeclKind::Param && p->decls.data[param].init != 0 &&
                    lambda_ordinal(p, p->decls.data[param].init, lambda, count, depth + 1, own, all)) {
                    return true;
                }
            }
        }
        if (own && p->nodes.data[at].kind == NodeKind::Lambda) {
            if (depth == 0) break;
            continue;
        }
        if (p->nodes.data[at].kind == NodeKind::DeclStmt) {
            // The initializers of the variables a statement declares.
            const Node& n = p->nodes.data[at];
            for (u32 decl = n.ref; decl < n.extra; ++decl) {
                const Decl& d = p->decls.data[decl];
                if ((d.kind == DeclKind::Var || d.kind == DeclKind::Decomposition) && d.parent == n.last && d.init != 0 && lambda_ordinal(p, d.init, lambda, count, depth + 1, own, all)) return true;
            }
        }
        if (p->nodes.data[at].first != 0 && lambda_ordinal(p, p->nodes.data[at].first, lambda, count, depth + 1, own, all)) return true;
        if (depth == 0) break;  // (the tree at `node`, not what follows it)
    }
    return false;
}

// The ordinal cl.exe numbers a lambda written in "decltype(...)" with: counted through the whole file
// in the order the decltype operators are written, from 1. (Of a lambda in no decltype, false.)
static bool decltype_lambda_ordinal(Sema* s, u32 lambda, u32* number) {
    const Parser* p = s->p;
    if (!s->decltype_lambdas_built) {
        // All of them are found once: a header may have thousands of decltypes, and few have a lambda.
        s->decltype_lambdas_built = true;
        Temp temp = temp_begin(&s->scratch);
        Array<u32> inside = {};
        inside.init(&s->scratch, 16);
        p->decltypes.for_each([&](u32 tok, u32 root) {
            u32 count = 0;
            inside.count = 0;
            lambda_ordinal(p, root, 0xFFFFFFFFu, &count, 0, false, &inside);
            if (count == 0) return;
            s->decltype_roots.push(Entity{tok, count});
            for (u32 i = 0; i < inside.count; ++i) {
                s->decltype_lambdas.find_or_add(inside.data[i], (u64{static_cast<u32>(s->decltype_roots.count) - 1} << 32) | (i + 1));
            }
        });
        temp_end(temp);
    }
    const u64* place = s->decltype_lambdas.find(lambda);
    if (place == nullptr) return false;
    u32 own_tok = s->decltype_roots.data[*place >> 32].decl;
    u32 before = 0;
    for (u32 i = 0; i < s->decltype_roots.count; ++i) {
        if (s->decltype_roots.data[i].decl < own_tok) before += s->decltype_roots.data[i].inst;
    }
    *number = before + static_cast<u32>(*place & 0xFFFFFFFFu);
    return true;
}

// The scope number cl.exe writes after "<lambda_N>@?" for the lambda at `lambda`: counted in the
// statements of the function (or lambda) whose body is `root`. The body's block is 1; then in the
// order written each block takes the next number, and so do the statements that open a scope of
// their own: an "if" takes two before its block (one more for its "else"), a loop or switch one, a
// range-for three. A lambda in a statement with no block of its own, "if (b) f([] {});", is 0.
// *counter is the last number taken, *scope the block the walk is in.
static bool lambda_scope_walk(const Parser* p, u32 node, u32 lambda, u32* counter, u32 scope, u32* found, u32 depth) {
    if (depth > 200) return false;
    for (u32 at = node; at != 0; at = p->nodes.data[at].next) {
        const Node& n = p->nodes.data[at];
        if (at == lambda) {
            *found = scope;
            return true;
        }
        switch (n.kind) {
            case NodeKind::Lambda: {
                // (Its parameters' defaults, and what its captures are made of, are written where it is; its body is numbered on its own.)
                u32 tok = n.tok;
                for (u32 init = next_init_capture(p, &tok); init != 0; init = next_init_capture(p, &tok)) {
                    if (lambda_scope_walk(p, init, lambda, counter, scope, found, depth + 1)) return true;
                }
                u32 param = n.ref;
                for (u32 i = 0; i < n.op && param != 0; ++i, param = p->decls.data[param].next) {
                    if (p->decls.data[param].kind == DeclKind::Param && p->decls.data[param].init != 0 &&
                        lambda_scope_walk(p, p->decls.data[param].init, lambda, counter, scope, found, depth + 1)) return true;
                }
                break;
            }
            case NodeKind::Compound: {
                u32 mine = ++*counter;
                if (lambda_scope_walk(p, n.first, lambda, counter, mine, found, depth + 1)) return true;
                break;
            }
            case NodeKind::If: {
                bool has_else = (n.reserved & 2) != 0;
                u32 count = 0;
                for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) ++count;
                u32 then_at = n.first;
                for (u32 k = 0; k + (has_else ? 2 : 1) < count; ++k) then_at = p->nodes.data[then_at].next;
                // The condition (and its init statement) first.
                for (u32 c = n.first; c != 0 && c != then_at; c = p->nodes.data[c].next) {
                    const Node& cn = p->nodes.data[c];
                    if (c == lambda) {
                        *found = scope;
                        return true;
                    }
                    if (cn.first != 0 && lambda_scope_walk(p, cn.first, lambda, counter, scope, found, depth + 1)) return true;
                }
                *counter += 2;
                u32 else_at = has_else ? p->nodes.data[then_at].next : 0;
                bool braced = p->nodes.data[then_at].kind == NodeKind::Compound;
                if (braced) {
                    u32 mine = ++*counter;
                    if (lambda_scope_walk(p, p->nodes.data[then_at].first, lambda, counter, mine, found, depth + 1)) return true;
                } else if (lambda_scope_walk(p, then_at, lambda, counter, 0, found, depth + 1)) {
                    return true;
                }
                if (else_at != 0) {
                    ++*counter;
                    if (p->nodes.data[else_at].kind == NodeKind::Compound) {
                        u32 mine = ++*counter;
                        if (lambda_scope_walk(p, p->nodes.data[else_at].first, lambda, counter, mine, found, depth + 1)) return true;
                    } else if (lambda_scope_walk(p, else_at, lambda, counter, 0, found, depth + 1)) {
                        return true;
                    }
                }
                break;
            }
            case NodeKind::While: case NodeKind::For: case NodeKind::Switch: case NodeKind::Do: case NodeKind::RangeFor: {
                *counter += n.kind == NodeKind::RangeFor ? 3 : 1;
                // (Its parts before the body are walked in the scope around it, the body last.)
                u32 last = n.first;
                if (n.kind != NodeKind::Do) {
                    for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) last = c;
                }
                for (u32 c = n.first; c != 0 && c != last; c = p->nodes.data[c].next) {
                    if (c == lambda) {
                        *found = scope;
                        return true;
                    }
                    if (p->nodes.data[c].first != 0 && lambda_scope_walk(p, p->nodes.data[c].first, lambda, counter, scope, found, depth + 1)) return true;
                }
                if (last != 0) {
                    if (p->nodes.data[last].kind == NodeKind::Compound) {
                        u32 mine = ++*counter;
                        if (lambda_scope_walk(p, p->nodes.data[last].first, lambda, counter, mine, found, depth + 1)) return true;
                    } else if (lambda_scope_walk(p, last, lambda, counter, 0, found, depth + 1)) {
                        return true;
                    }
                    if (n.kind == NodeKind::Do && lambda_scope_walk(p, p->nodes.data[last].next, lambda, counter, scope, found, depth + 1)) return true;
                }
                break;
            }
            case NodeKind::DeclStmt: {
                for (u32 decl = n.ref; decl < n.extra; ++decl) {
                    const Decl& d = p->decls.data[decl];
                    if ((d.kind == DeclKind::Var || d.kind == DeclKind::Decomposition) && d.parent == n.last && d.init != 0 &&
                        lambda_scope_walk(p, d.init, lambda, counter, scope, found, depth + 1)) return true;
                }
                break;
            }
            default:
                if (n.first != 0 && lambda_scope_walk(p, n.first, lambda, counter, scope, found, depth + 1)) return true;
                break;
        }
        if (depth == 0) break;
    }
    return false;
}

bool put_array_element(Mangler* m, QualType element, u32 quals);
bool put_template_arg(Mangler* m, const TArg& arg, u32 depth);

// What tells the class number `at` of Sema::closure_bind_list from the others of its lambda, those the lambda has where the
// "auto" parameters around it have other types: a hash of the names of what they are here. A function of an inline
// function is made in every file that calls it, and the linker keeps one by its name: no number of this file's alone will do.
// Where a type has no name, or two classes would have one mark, it is such a number, and `own_mark` is set.
static u64 closure_mark(Mangler* m, u32 at) {
    Sema* s = m->s;
    if (const u64 known = s->closure_bind_list.data[at - 1].mark; known != 0) return known;
    const ClosureBind bind = s->closure_bind_list.data[at - 1];
    const u64 begin = m->out->pos;
    const u64 word = (u64{bind.pack_at} << 32) | (bind.count << 16) | bind.pack_count;
    put(m, Str{reinterpret_cast<const char*>(&word), sizeof(word)});
    for (u32 at_element = bind.element; at_element != 0; at_element = s->closure_elements.data[at_element - 1].outer) {
        put(m, Str{reinterpret_cast<const char*>(&s->closure_elements.data[at_element - 1].pack_at), sizeof(u32)});
    }
    // (Each with names and types numbered of its own.)
    const auto write = [&](const TArg& arg) {
        Mangler own = {};
        own.s = s;
        own.out = m->out;
        return put_template_arg(&own, arg, 0);
    };
    const auto write_types = [&](u32 types, u32 count) {
        bool all = true;
        for (u32 i = 0; i < count && all; ++i) {
            TArg arg = {};
            arg.kind = ArgKind::Type;
            arg.type = s->type_lists.data[types + i];
            all = write(arg);
        }
        put(m, '@');
        return all;
    };
    bool told = true;
    for (u32 i = 0; i < bind.count && told; ++i) {
        TArg arg = {};
        arg.kind = ArgKind::Type;
        arg.type = bind.types[i];
        told = write(arg);
    }
    put(m, '@');
    told = told && write_types(bind.pack_types, bind.pack_count);
    for (u32 outer = bind.outer_packs; outer != 0 && told; outer = s->outer_packs.data[outer - 1].next) {
        told = write_types(s->outer_packs.data[outer - 1].types, s->outer_packs.data[outer - 1].count);
    }
    for (u32 i = 0; i < bind.own_value_count && told; ++i) {
        told = write(bind.own_value_args[i]);
        put(m, '@');
    }
    u64 mark = told ? xxh3_64(m->out->base + begin, m->out->pos - begin) | 1 : at;
    m->out->pos = begin;
    if (told) {
        const u64 key = hash_u64(mark ^ ((u64{bind.inst} << 32) | bind.lambda));
        const u32* same = s->closure_binds.find(key);
        told = same == nullptr;
        if (told) s->closure_binds.put(key, at);
    }
    ClosureBind& kept = s->closure_bind_list.data[at - 1];
    kept.mark = told ? mark : at;
    kept.own_mark = !told;
    return kept.mark;
}

// A lambda's class as a type, up to where it is written: "V<lambda_N>@", or "V<lambda_P_N>@" where `param` is not 0. Inside a
// lambda with "auto" parameters, a class for each call of that one (`bind`, Type::b), told apart by the types it was typed with.
static void put_lambda_name(Mangler* m, u32 param, u32 number, u32 bind) {
    Sema* s = m->s;
    char text[64] = {};
    int len = param != 0 ? std::snprintf(text, sizeof(text), "<lambda_%u_%u", param, number) : std::snprintf(text, sizeof(text), "<lambda_%u", number);
    if (bind != 0) len += std::snprintf(text + len, sizeof(text) - static_cast<u64>(len), "_%llx", static_cast<unsigned long long>(closure_mark(m, bind)));
    text[len++] = '>';
    char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
    std::memcpy(kept, text, static_cast<u64>(len));
    put(m, 'V');
    put_name(m, Str{kept, static_cast<u64>(len)});
    if (bind != 0 && s->closure_bind_list.data[bind - 1].own_mark) put_own_mark(m);
}

// The text "?N?" that follows "<lambda_M>" for the lambda at `lambda` written in the body `root`.
static void put_lambda_scope(Mangler* m, u32 root, u32 lambda) {
    u32 counter = 0;
    u32 found = 1;
    if (root != 0) lambda_scope_walk(m->s->p, root, lambda, &counter, 1, &found, 0);
    put(m, '?');
    put_number(m, static_cast<i64>(found) + 1);  // (a number n is written as the digit n - 1)
    put(m, '?');
}

// The innermost lambda in the tree at `node` whose body the lambda at `lambda` is written in:
// *around is that, if `lambda` is found (0 if it is in none). `outer` is the one being looked in.
bool lambda_around(const Parser* p, u32 node, u32 lambda, u32 outer, u32* around, u32 depth) {
    if (depth > 256) return false;
    for (u32 at = node; at != 0; at = p->nodes.data[at].next) {
        if (at == lambda) {
            *around = outer;
            return true;
        }
        const Node& n = p->nodes.data[at];
        if (n.kind == NodeKind::Lambda) {
            // (A lambda in its parameters' default arguments or in what a capture is made of is around it, not in it.)
            u32 tok = n.tok;
            for (u32 init = next_init_capture(p, &tok); init != 0; init = next_init_capture(p, &tok)) {
                if (lambda_around(p, init, lambda, outer, around, depth + 1)) return true;
            }
            u32 param = n.ref;
            for (u32 i = 0; i < n.op && param != 0; ++i, param = p->decls.data[param].next) {
                if (p->decls.data[param].kind == DeclKind::Param && p->decls.data[param].init != 0 &&
                    lambda_around(p, p->decls.data[param].init, lambda, outer, around, depth + 1)) {
                    return true;
                }
            }
            if (n.last != 0 && lambda_around(p, n.last, lambda, at, around, depth + 1)) return true;
        } else {
            if (n.kind == NodeKind::DeclStmt) {
                for (u32 decl = n.ref; decl < n.extra; ++decl) {
                    const Decl& d = p->decls.data[decl];
                    if ((d.kind == DeclKind::Var || d.kind == DeclKind::Decomposition) && d.parent == n.last && d.init != 0 &&
                        lambda_around(p, d.init, lambda, outer, around, depth + 1)) {
                        return true;
                    }
                }
            }
            if (n.first != 0 && lambda_around(p, n.first, lambda, outer, around, depth + 1)) return true;
        }
        if (depth == 0) break;
    }
    return false;
}

// The same of the lambda at `lambda` in the function body `body`, remembered: 0 if it is in no other or not in the body.
static u32 lambda_in_body_around(Sema* s, u32 body, u32 lambda) {
    bool added = false;
    u32* known = s->lambdas_around_lambdas.find_or_add((u64{body} << 32) | lambda, 0, &added);
    if (added) lambda_around(s->p, body, lambda, 0, known, 0);
    return *known;
}

bool put_object_value(Mangler* m, QualType type, const Value* slots, u32 length, u32* at, bool with_type, u32 depth);
static bool put_variable_name(Mangler* m, u32 var, u32 var_inst, QualType local_type = 0);

bool mangle_in_names(Mangler* m, u32 decl, u32 inst);
static bool put_array_type(Mangler* m, QualType q, bool qualified);

// The name of class `type` without the letter of its key before it, "V@N@@" of "UV@N@@".
static bool put_class_name(Mangler* m, QualType type) {
    const u64 at = arena_pos(m->out);
    if (!put_type(m, type, false)) return false;
    const u64 end = arena_pos(m->out);
    if (end <= at + 1) return false;
    char* text = reinterpret_cast<char*>(m->out->base) + at;
    std::memmove(text, text + 1, end - at - 1);
    arena_reset_to(m->out, end - 1);
    return true;
}

// The name of the function `function` (its declaration, and its instance << 32) as a template's argument that is its address, of type
// `vt`, has it. With `fields`, a member function's has after it what a pointer of its class's inheritance model (`model`) keeps beside the
// function: how far "this" is moved, in 32 bits, where the vbptr is, and 4 times the vbtable's entry of the virtual base it is in.
// (Of the class that declares it, as clang writes them: not how far that is into the class the pointer names.)
static bool put_function_address(Mangler* m, const Type& vt, u64 function, u32 model, bool fields) {
    Sema* s = m->s;
    u32 fn = static_cast<u32>(function);
    u32 fn_inst = static_cast<u32>(function >> 32);
    const Decl& fd = s->p->decls.data[fn];
    u64 table = 0;
    u32 entry = 0;
    u32 vbptr_at = 0;
    bool named = false;
    if (vt.kind == TypeKind::MemberPointer && fd.kind == DeclKind::Function && s->p->scopes.data[fd.scope].kind == ScopeKind::Class) {
        // (A virtual member function's: the function that calls what the object's
        // table has at its slot, "??_9C@@$B", the slot's place in the table, "AA".)
        bool outside = false;
        u32 owner_instance = owner_inst(s, fn, fn_inst, &outside);
        bool unknown = false;
        bool is_virtual = !outside && (function_facts(s, fn, owner_instance, &unknown) & kFactVirtual) != 0;
        if (is_virtual || unknown) {
            u32 slot = 0;
            u32 owner = s->p->scopes.data[fd.scope].owner;
            if (unknown || !sema_vtable_place(s, member_declaration(s, fn, owner_instance), owner_instance, &table, &slot) || (table != 0 && !fields))
                return false;
            // (Its slot may be in the table of a virtual base of the class that declares it.)
            Why why = Why::None;
            const RecordLayout* own = table != 0 ? layout_of(s, owner, owner_instance, &why) : nullptr;
            if (table != 0 && own == nullptr) return false;
            for (u32 i = own != nullptr ? own->base_count - own->vbase_count : 0; own != nullptr && i < own->base_count; ++i) {
                const BasePlace base = s->bases.data[own->first_base + i];
                const RecordLayout* inside = layout_of_base(s, base);
                if (inside == nullptr) return false;
                if (table < base.offset || table - base.offset >= (inside->nv_size != 0 ? inside->nv_size : 1)) continue;
                const Type pointed = canonical_type(s, vt.b);
                const RecordLayout* whole = pointed.kind == TypeKind::Record ? layout_of(s, pointed.a, pointed.d, &why) : nullptr;
                if (whole == nullptr || !vbtable_index(s, own, inside, &entry, 0)) return false;
                vbptr_at = static_cast<u32>(whole->vbptr_offset);
                table -= base.offset;
                break;
            }
            put(m, str_lit("??_9"));
            // (The class as one of this name's own, "1" where it came before; without the letter of its key.)
            if (!put_class_name(m, canonical(s, type_record(s, tag_key(s, owner), owner_instance)) & ~kQualMask)) return false;
            put(m, str_lit("$B"));
            put_number(m, static_cast<i64>(slot) * 8);
            put(m, str_lit("AA"));
            named = true;
        }
    }
    const u32 outer_inst = m->inst;
    const u32 outer_part = m->part_home;
    if (!named) {
        m->inst = fn_inst;
        m->part_home = 0;
        named = mangle_function(m, fn);
        m->inst = outer_inst;
        m->part_home = outer_part;
    }
    if (!fields || model == 0) return named;
    u32 maker_at = 0;
    if (model == 2 && entry == 0 && !vbptr_maker_place(s, vt.b, &maker_at)) return false;
    put_number(m, static_cast<i64>(static_cast<u32>(table) - maker_at));
    if (model == 3) put_number(m, vbptr_at);
    if (model >= 2) put_number(m, static_cast<i64>(entry) * 4);
    return named;
}

// A pointer to a member in an object given as a template argument: a function's name after "E", a data member's class and name
// after "8" ("82@y@@"), "N" for none.
static bool put_member_pointer_value(Mangler* m, const Type& c, const Value& v) {
    Sema* s = m->s;
    const Parser* p = s->p;
    u32 model = 0;
    if (v.object != 0) return false;
    if (canonical_type(s, c.a).kind == TypeKind::Function) {
        if (v.bits == 0) {
            if (!inheritance_model(s, c.b, &model)) return false;
            put(m, model == 0 ? str_lit("N") : model == 1 ? str_lit("HA@") : model == 2 ? str_lit("IA@A@") : str_lit("JA@A@?0"));
            return true;
        }
        put(m, 'E');
        return put_function_address(m, c, v.bits, 0, false);
    }
    if (v.width == 0 || v.bits == ~u64{0}) {
        put(m, 'N');
        return true;
    }
    const Type cls = canonical_type(s, c.b);
    Why why = Why::None;
    const RecordLayout* layout = cls.kind == TypeKind::Record ? layout_of(s, cls.a, cls.d, &why) : nullptr;
    if (layout == nullptr || (layout->flags & kLayoutUnion)) return false;
    for (u32 i = 0; i < layout->field_count; ++i) {
        const u32 field = s->field_decls.data[layout->first_field + i];
        const u32 name = p->decls.data[field].name;
        if (s->field_offsets.data[layout->first_field + i] != v.bits * 8 || name == 0 || name >= kNameSpecial) continue;
        // (The class's name without the letter of its key.)
        put(m, '8');
        if (!put_class_name(m, canonical(s, c.b) & ~kQualMask)) return false;
        put_name(m, ident_text(s, name));
        put(m, '@');
        return true;
    }
    return false;
}

// A union's value: "7", the union, the member that holds it, its value and "@" ("7TV@@i@0A@@"). Its last slot says which member
// that is.
static bool put_union_value(Mangler* m, QualType type, const RecordLayout& layout, const Value* slots, u32 length, u32* at, u32 depth) {
    Sema* s = m->s;
    const Parser* p = s->p;
    if (layout.field_count == 0 || layout.base_count != 0) return false;
    const u32 told = *at + union_slots(s, &layout, 0);
    if (told >= length || slots[told].bits >= layout.field_count) return false;
    const u32 field = s->field_decls.data[layout.first_field + static_cast<u32>(slots[told].bits)];
    const Decl& d = p->decls.data[field];
    if (d.kind != DeclKind::Field || d.name == 0) return false;
    const QualType held = canonical(s, decl_type(s, field, layout.inst)) & ~kQualMask;
    const TypeKind kind = canonical_type(s, held).kind;
    if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer && kind != TypeKind::Array && kind != TypeKind::Record) return false;
    put(m, '7');
    if (!put_type(m, canonical(s, type) & ~kQualMask, false)) return false;
    put_name(m, ident_text(s, d.name));
    if (!put_object_value(m, held, slots, told, at, false, depth + 1)) return false;
    *at = told + 1;
    put(m, '@');
    return true;
}

// The steps from an object of `type` to the one of type `to` at `offset` in it, put in `steps` from *count on. False if there is
// none, or a base on the way is an instance of a class template (whose name is not followed here).
static bool place_steps(Sema* s, QualType type, u64 offset, QualType to, PlaceStep* steps, u32* count) {
    if (offset == 0 && ((canonical(s, type) ^ to) & ~kQualMask) == 0) return true;
    const u32 at = *count;
    if (at == kMaxPlaceSteps) return false;
    const Type c = canonical_type(s, type);
    Why why = Why::None;
    u64 bytes = 0;
    u32 align = 0;
    if (c.kind == TypeKind::Array) {
        if ((c.flags & kTypeIncomplete) || !sema_size_align(s, c.a, &bytes, &align, &why) || bytes == 0 || offset / bytes > c.b) return false;
        // (The place past the last element is one too, "a + 3".)
        steps[at] = {offset / bytes, 0, 0};
        *count = at + 1;
        if (offset / bytes < c.b ? place_steps(s, c.a, offset % bytes, to, steps, count) : offset % bytes == 0 && ((canonical(s, c.a) ^ to) & ~kQualMask) == 0) return true;
        *count = at;
        return false;
    }
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0) return false;
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        const QualType base = type_record(s, b.decl, b.inst);
        if (b.inst != 0 || offset < b.offset || !sema_size_align(s, base, &bytes, &align, &why) || offset - b.offset >= bytes) continue;
        steps[at] = {0, s->p->decls.data[b.decl].name, 0};
        *count = at + 1;
        if (steps[at].name != 0 && place_steps(s, base, offset - b.offset, to, steps, count)) return true;
    }
    // (A member the place is inside before one it is just past: "&o.next.g" is not the place past the last element of the array before "next".)
    for (u32 past = 0; past < 2; ++past) {
        for (u32 i = 0; i < layout->field_count; ++i) {
            const u32 field = s->field_decls.data[layout->first_field + i];
            const u64 bit = s->field_offsets.data[layout->first_field + i];
            const QualType held = decl_type(s, field, layout->inst);
            if (held == 0 || is_unresolved(s, held) || bit % 8 != 0 || offset < bit / 8 || !sema_size_align(s, held, &bytes, &align, &why) || offset - bit / 8 > bytes ||
                (offset - bit / 8 == bytes) != (past != 0))
                continue;
            // (An unnamed struct or union's members are named as the class's own.)
            const u32 name = s->p->decls.data[field].name;
            steps[at] = {0, name, 0};
            *count = name != 0 ? at + 1 : at;
            if (place_steps(s, held, offset - bit / 8, to, steps, count)) return true;
        }
    }
    *count = at;
    return false;
}

// One template argument: a type as it is, with "$$C" and its qualifiers before one that has
// them; a value as "$0" and the number. A pack's arguments one after another, "$$V" if it has
// none (an empty pack of values, "$S", is written by the caller, which knows the parameter).
// An object of a class given as a template argument, from its slots in Sema::const_cells,
// as clang writes it: "2", the class, each base and member in turn, "@" ("$2UV@@H02@@" for
// "V{3}"). A member of a scalar type has its type before "0" and the number; an element of an
// array does not, and has "@" after it ("3D0GB@@0A@@@" for char[2] "a"). False for what this
// does not write.
bool put_object_value(Mangler* m, QualType type, const Value* slots, u32 length, u32* at, bool with_type, u32 depth) {
    Sema* s = m->s;
    if (depth > 16) return false;
    const Type c = canonical_type(s, type);
    switch (c.kind) {
        case TypeKind::Builtin:
        case TypeKind::Enum: {
            if (*at >= length) return false;
            const Value v = slots[(*at)++];
            if (v.object != 0) return false;
            bool is_bool = c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool;
            if (c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble)) {
                if (with_type && !put_type(m, canonical(s, type) & ~kQualMask, false)) return false;
                put_floating(m, c.builtin, v.bits);
                return true;
            }
            if (c.kind == TypeKind::Builtin && c.builtin == Builtin::NullPtr) {
                put(m, with_type ? str_lit("$$T0A@") : str_lit("0A@"));
                return true;
            }
            if (c.kind == TypeKind::Builtin && !is_bool && !builtin_is_integer(c.builtin)) return false;
            if (with_type && !put_type(m, canonical(s, type) & ~kQualMask, false)) return false;
            put(m, '0');
            if (is_bool) {
                put_number(m, v.bits != 0 ? 1 : 0);
            } else if (v.width == 128 || holds_uint128(m->s, type)) {
                put_wide_number(m, v);
            } else if (v.is_unsigned || v.width >= 64) {
                put_number(m, static_cast<i64>(v.bits));
            } else {
                put_number(m, value_signed(v));
            }
            return true;
        }
        case TypeKind::LValueRef:
        case TypeKind::RValueRef:
        case TypeKind::Pointer: {
            // A null one, "PEBD0A@", a variable's address, "PEAHE?n@@3HA", an element's of an array, "PEAH5CE?a@@3PAHA02@@", a member's,
            // "PEAH56E?s@@3US@@Ab@@@", or a function's, "P6AXXZE?f@@YAXXZ". A reference is what it is bound to.
            if (*at >= length) return false;
            const Value v = slots[(*at)++];
            if (with_type && !put_type(m, canonical(s, type) & ~kQualMask, false)) return false;
            ConstString place = {};
            const u32 var = constant_pointer_address(s, v, c.kind == TypeKind::Pointer ? type : type_pointer(s, c.a), &place) ? place.variable : 0;
            const u64 offset = place.element * place.unit;
            const u32 var_inst = var != 0 ? place.variable_inst : 0;  // (a variable template's, "&fake<Obj>.alpha")
            const QualType var_type = var != 0 ? decl_type(s, var, var_inst) : 0;
            const QualType to = canonical(s, c.a) & ~kQualMask;
            const Type part = canonical_type(s, to);
            const TypeKind of = var_type != 0 ? canonical_type(s, var_type).kind : TypeKind::None;
            const bool untyped = part.kind == TypeKind::Builtin && part.builtin == Builtin::Void && of != TypeKind::Array && of != TypeKind::Record;
            if (offset == 0 && var_type != 0 && (untyped || ((canonical(s, var_type) ^ to) & ~kQualMask) == 0)) {
                put(m, 'E');
                return put_variable_name(m, var, var_inst);
            }
            PlaceStep steps[kMaxPlaceSteps] = {};
            u32 count = 0;
            if (var_type != 0 && place_steps(s, var_type, offset, to, steps, &count)) {
                if (c.kind == TypeKind::Pointer) put(m, '5');
                for (u32 i = count; i > 0; --i) put(m, steps[i - 1].name != 0 ? '6' : 'C');
                put(m, 'E');
                if (!put_variable_name(m, var, var_inst)) return false;
                for (u32 i = 0; i < count; ++i) {
                    if (steps[i].name != 0) {
                        put_name(m, ident_text(s, steps[i].name));
                    } else {
                        put(m, '0');
                        put_number(m, static_cast<i64>(steps[i].index));
                    }
                    put(m, '@');
                }
                if (c.kind == TypeKind::Pointer) put(m, '@');
                return true;
            }
            if (constant_function_address(s, v)) {
                put(m, 'E');
                return put_function_address(m, Type{}, v.bits, 0, false);
            }
            u32 decl = 0;
            u32 inst = 0;
            QualType closure = 0;
            if (constant_address_named(s, v, &decl, &inst, &closure) && closure != 0) {
                // (The function a lambda converts to, its closure's "__invoke".)
                put(m, str_lit("E?__invoke@"));
                if (!put_type(m, closure, false)) return false;
                put(m, '@');
                return true;
            }
            if (v.object != 0 || v.bits != 0 || c.kind != TypeKind::Pointer) return false;
            put(m, str_lit("0A@"));
            return true;
        }
        case TypeKind::MemberPointer: {
            if (*at >= length) return false;
            const Value v = slots[(*at)++];
            return (!with_type || put_type(m, canonical(s, type) & ~kQualMask, false)) && put_member_pointer_value(m, c, v);
        }
        case TypeKind::Array: {
            if (c.flags & kTypeIncomplete) return false;
            put(m, '3');
            const QualType element = canonical(s, c.a) & ~kQualMask;
            if (!(type_of(s, element).kind == TypeKind::Array ? put_array_type(m, element, true) : put_type(m, element, false))) return false;
            for (u32 i = 0; i < c.b; ++i) {
                if (!put_object_value(m, c.a, slots, length, at, false, depth + 1)) return false;
                put(m, '@');
            }
            put(m, '@');
            return true;
        }
        case TypeKind::Record: {
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout == nullptr || layout->vbase_count != 0) return false;
            if (layout->flags & kLayoutUnion) return put_union_value(m, type, *layout, slots, length, at, depth);
            put(m, '2');
            if (!put_type(m, canonical(s, type) & ~kQualMask, false)) return false;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace b = s->bases.data[layout->first_base + i];
                if (!put_object_value(m, type_record(s, b.decl, b.inst), slots, length, at, true, depth + 1)) return false;
            }
            if (layout->field_count == 0 && layout->base_count == 0) ++*at;  // (an empty class's one slot)
            for (u32 i = 0; i < layout->field_count; ++i) {
                u32 field = s->field_decls.data[layout->first_field + i];
                if (s->p->decls.data[field].name == 0 && s->p->decls.data[field].kind == DeclKind::Field) {
                    ++*at;  // (a bit-field with no name: left out)
                    continue;
                }
                if (!put_object_value(m, decl_type(s, field, layout->inst), slots, length, at, true, depth + 1)) return false;
            }
            put(m, '@');
            return true;
        }
        default: return false;
    }
}

// A variable's whole name, as a template's argument that refers to it has it.
static bool put_variable_name(Mangler* m, u32 var, u32 var_inst, QualType local_type) {
    Sema* s = m->s;
    const Parser* p = s->p;
    if (p->decls.data[var].flags & kDeclLocal) {
        // A function's static local: named as the function names it.
        u32 fn = 0;
        for (u32 at = p->decls.data[var].scope, steps = 0; at > 1 && steps < 64; at = p->scopes.data[at].parent, ++steps) {
            if (p->scopes.data[at].kind == ScopeKind::Function && p->scopes.data[at].owner != 0) {
                fn = p->scopes.data[at].owner;
                break;
            }
        }
        return fn != 0 && sema_mangle_static_local(s, var, fn, var_inst, local_type, m->out);
    }
    // (Its names are among those of the whole name, "?d@N@@3UD@2@A" after "N" was written, and no
    // mark says it is this file's alone, as clang has it.)
    const bool before = s->names_constants;
    s->names_constants = true;
    const bool ok = mangle_in_names(m, var, var_inst);
    s->names_constants = before;
    return ok;
}

// An array type on its own, "S<int[3]>": "$$BY", how many bounds it has, each bound, the element, with "$$C" and its qualifiers
// before one that has them (unless they are left out, as "typeid" does).
static bool put_array_type(Mangler* m, QualType q, bool qualified) {
    Sema* s = m->s;
    u64 bounds[8] = {};
    u32 count = 0;
    QualType element = q;
    u32 quals = 0;
    for (;;) {
        const Type ec = type_of(s, element);
        if (ec.kind != TypeKind::Array) break;
        // (Only the first bound can be left out: "T[]", written as a bound of 0.)
        if (count == 8 || ((ec.flags & kTypeIncomplete) && count != 0)) return false;
        quals |= qt_quals(element);
        bounds[count++] = (ec.flags & kTypeIncomplete) ? 0 : ec.b;
        element = canonical(s, ec.a);
    }
    quals |= qt_quals(element);
    put(m, str_lit("$$BY"));
    put_number(m, count);
    for (u32 i = 0; i < count; ++i) put_number(m, static_cast<i64>(bounds[i]));
    // (A pointer says its own in its letter: "$$BY02QEAH".)
    const TypeKind of = type_of(s, element).kind;
    if (of == TypeKind::Pointer || of == TypeKind::MemberPointer) return put_type(m, qualified ? element | quals : element & ~kQualMask, false);
    if (qualified && (quals & (kQualConst | kQualVolatile))) {
        put(m, str_lit("$$C"));
        put(m, qualifier_code(quals));
    }
    return put_type(m, element & ~kQualMask, false);
}

bool put_template_arg(Mangler* m, const TArg& arg, u32 depth) {
    Sema* s = m->s;
    if (depth > 8) return false;
    switch (arg.kind) {
        case ArgKind::Type: {
            if (arg.type == 0 || is_unresolved(s, arg.type)) return false;
            QualType q = canonical(s, arg.type);
            TypeKind kind = type_of(s, q).kind;
            if (kind == TypeKind::Array) {
                return put_array_type(m, q, true);
            }
            if (kind == TypeKind::Function) {
                // A function type, "TFunctionRef<void (int)>": "$$A6" and the function. One
                // qualified as a member function is ("R" of "R T::*" given "&T::f" of a const f),
                // as clang writes it: "$$A8@@E", the qualifiers' letter and the function.
                const Type fc = type_of(s, q);
                if (fc.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue)) {
                    put(m, str_lit("$$A8@@E"));
                    // (And its reference qualifier, 'G' for & and 'H' for &&, before them.)
                    if (fc.flags & kTypeRefLValue) put(m, 'G');
                    if (fc.flags & kTypeRefRValue) put(m, 'H');
                    put(m, static_cast<char>('A' + ((fc.flags & kTypeConst) ? 1 : 0) + ((fc.flags & kTypeVolatile) ? 2 : 0)));
                } else {
                    put(m, str_lit("$$A6"));
                }
                return put_function(m, fc, false, 0, false, true);
            }
            bool pointer = kind == TypeKind::Pointer || kind == TypeKind::MemberPointer || kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
            if (!pointer && (qt_quals(q) & (kQualConst | kQualVolatile))) {
                put(m, str_lit("$$C"));
                put(m, qualifier_code(qt_quals(q)));
            }
            return put_type(m, pointer ? q : q & ~kQualMask, false);
        }
        case ArgKind::Value: {
            // (A literal given for a parameter of a function template has no type here: an
            // integer.)
            const Type vt = arg.type != 0 ? canonical_type(s, arg.type) : Type{};
            if (arg.reserved == kArgMember) {
                // A pointer to a data member of a class with no virtual base: "$0" and its offset
                // (for a parameter declared "auto", "$M", the type, then "0" and the offset).
                if (m->auto_value) {
                    put(m, str_lit("$M"));
                    if (!put_type(m, canonical(s, arg.type), false)) return false;
                } else {
                    put(m, '$');
                }
                // (In the virtual inheritance model "F", in the unspecified one "G", and the pointer's other fields, each zero.)
                u32 model = 0;
                if (vt.kind != TypeKind::MemberPointer || !inheritance_model(s, vt.b, &model) || model < 2) model = 0;
                put(m, model == 0 ? '0' : model == 2 ? 'F' : 'G');
                // (Kept from the base its vbptr was made for.)
                u32 maker_at = 0;
                if (model == 2 && !vbptr_maker_place(s, vt.b, &maker_at)) return false;
                put_number(m, static_cast<i64>(arg.value) - maker_at);
                if (model != 0) put(m, model == 2 ? str_lit("A@") : str_lit("A@A@"));
                return true;
            }
            if (arg.reserved == kArgUuid) {
                // The GUID of a class, "&__uuidof(C)": "$1" and the name of the constant clang-cl makes of it.
                u8 g[16] = {};
                if (!class_uuid(s, static_cast<u32>(arg.value), g)) return false;
                put(m, str_lit("$1?"));
                char text[96] = {};
                int len = std::snprintf(text, sizeof text, "_GUID_%02x%02x%02x%02x_%02x%02x_%02x%02x_%02x%02x_%02x%02x%02x%02x%02x%02x@@3U__s_GUID@@B", g[0], g[1], g[2], g[3], g[4], g[5],
                                        g[6], g[7], g[8], g[9], g[10], g[11], g[12], g[13], g[14], g[15]);
                for (int i = 0; i < len; ++i) put(m, text[i]);
                return true;
            }
            if (arg.reserved == kArgParamObject && vt.kind == TypeKind::Record) {
                // The template parameter object of a class, by reference or by address: "$1", its special name "?__N"
                // (as a name "?" begins), its value as a template argument of the class is, and "@" to end the name.
                u32 length = 0;
                const Value* slots = constant_object_slots(s, static_cast<u32>(arg.value), &length);
                if (slots == nullptr) return false;
                u32 at = 0;
                put(m, str_lit("$1??__N"));
                if (!put_object_value(m, arg.type, slots, length, &at, true, 0)) return false;
                put(m, '@');
                return true;
            }
            if (arg.reserved == kArgVariable) {
                // A variable, or its address: "$1" and the variable's whole name. (For a pointer
                // declared "auto", "$M" and its type first.)
                if (m->auto_value && vt.kind == TypeKind::Pointer) {
                    put(m, str_lit("$M"));
                    if (!put_type(m, canonical(s, arg.type), false)) return false;
                    put(m, '1');
                } else {
                    put(m, str_lit("$1"));
                }
                // (A static local declared "auto" has the type it was deduced to, which is the argument's.)
                const u32 var = static_cast<u32>(arg.value);
                QualType local_type = 0;
                if ((s->p->decls.data[var].flags & kDeclLocal) && unresolved_why(s, decl_type(s, var, static_cast<u32>(arg.value >> 32))) == Why::Auto) {
                    const Type given = canonical_type(s, arg.type);
                    local_type = given.kind == TypeKind::Pointer ? given.a : arg.type;
                }
                return put_variable_name(m, var, static_cast<u32>(arg.value >> 32), local_type);
            }
            if (arg.reserved == kArgSubobject) {
                // An element or a member of a variable, "$C1?arr@@3PAHA00@" and "$61?om@@3UM@@Ay@@": "C" or "6" for each step, the
                // last first, "1" and the variable's name, then "0" and the index, or the member's name, of each.
                const u32 head = static_cast<u32>(arg.value);
                const u32 count = s->targs.data[head].reserved2;
                const TArg* steps = s->targs.data + head + 3;
                // (Past an object, "&om.x + 1": "5E" and the variable's name alone, as clang writes it.)
                const bool past = count != 0 && steps[count - 1].reserved2 == 3;
                if (m->auto_inside) {
                    put(m, str_lit("$M"));
                    // (A parameter declared "auto&": the reference's type.)
                    const QualType written = vt.kind == TypeKind::Pointer ? canonical(s, arg.type) : type_reference(s, canonical(s, arg.type), false);
                    if (!put_type(m, written, false)) return false;
                } else {
                    put(m, str_lit("$"));
                }
                const u64 var = s->targs.data[head].value;
                if (past) {
                    put(m, str_lit("5E"));
                    if (!put_variable_name(m, static_cast<u32>(var), static_cast<u32>(var >> 32))) return false;
                    put(m, '@');
                    return true;
                }
                for (u32 i = count; i-- > 0;) put(m, steps[i].reserved2 == 0 ? 'C' : '6');
                put(m, '1');
                if (!put_variable_name(m, static_cast<u32>(var), static_cast<u32>(var >> 32))) return false;
                for (u32 i = 0; i < count; ++i) {
                    if (steps[i].reserved2 == 0) {
                        put(m, '0');
                        put_number(m, static_cast<i64>(steps[i].value));
                        put(m, '@');
                    } else {
                        // (A member, or a base: its name, with the arguments of a template's.)
                        const Decl& field = s->p->decls.data[static_cast<u32>(steps[i].value)];
                        if (const u32 inst = static_cast<u32>(steps[i].value >> 32); inst != 0) {
                            if (!put_template_name(m, field.name, inst, false)) return false;
                        } else
                            put_name(m, strtab_get(&s->p->pp->session->idents, StrId{field.name}));
                        put(m, '@');
                    }
                }
                return true;
            }
            if (arg.reserved == kArgFunction) {
                // A function's address: "$1" and the function's whole name. For a parameter
                // declared "auto", "$M" and the type it turned out to have come first.
                // (A member function's: "$H", "$I" or "$J" where its class has the multiple, the virtual or the unspecified inheritance
                // model, and after the name the pointer's other fields, one to three, each zero.)
                u32 model = 0;
                if (vt.kind == TypeKind::MemberPointer && !inheritance_model(s, vt.b, &model)) return false;
                if (m->auto_value) {
                    put(m, str_lit("$M"));
                    if (!put_type(m, canonical(s, arg.type), false)) return false;
                } else {
                    put(m, '$');
                }
                put(m, "1HIJ"[model]);
                return put_function_address(m, vt, arg.value, model, true);
            }
            if (m->auto_value && (vt.kind == TypeKind::Builtin || vt.kind == TypeKind::Enum || arg.type == 0) && arg.reserved != kArgFloating) {
                // A number, or nullptr, for a parameter declared "auto": "$M", its type, "0" and the number.
                put(m, str_lit("$M"));
                if (arg.type == 0) {
                    put(m, arg.reserved2 == 2 ? str_lit("I") : arg.reserved2 == 3 ? str_lit("_J") : arg.reserved2 == 4 ? str_lit("_K") : str_lit("H"));
                } else if (!put_type(m, canonical(s, arg.type) & ~kQualMask, false)) {
                    return false;
                }
                put(m, '0');
                put_arg_number(m, arg);
                return true;
            }
            if (arg.reserved == kArgFloating) {
                // A floating number: "$" and its bits, for a parameter declared "auto" "$M" and its type first.
                put(m, m->auto_value ? str_lit("$M") : str_lit("$"));
                if (m->auto_value && !put_type(m, canonical(s, arg.type) & ~kQualMask, false)) return false;
                put_floating(m, vt.builtin, arg.value);
                return true;
            }
            if (arg.reserved == kArgLambda) {
                // (The function of a lambda's closure, its "__invoke": named by the closure.)
                put(m, str_lit("$1?__invoke@"));
                if (!put_type(m, static_cast<QualType>(arg.value & 0xFFFFFFFFu), false)) return false;
                put(m, '@');
                return true;
            }
            if (arg.reserved == kArgObject && vt.kind == TypeKind::Closure) {
                put(m, str_lit("$2"));
                if (!put_type(m, canonical(s, arg.type) & ~kQualMask, false)) return false;
                put(m, '@');
                return true;
            }
            if (arg.reserved == kArgObject && vt.kind == TypeKind::Record) {
                // An object of a class: "$" and its value.
                u32 length = 0;
                const Value* slots = constant_object_slots(s, static_cast<u32>(arg.value), &length);
                if (slots == nullptr) return false;
                u32 at = 0;
                put(m, '$');
                return put_object_value(m, arg.type, slots, length, &at, true, 0);
            }
            if ((vt.kind == TypeKind::Pointer && arg.value == 0) || (vt.kind == TypeKind::Builtin && vt.builtin == Builtin::NullPtr && !m->auto_value)) {
                // A null pointer, as "std::enable_if_t<...>* = nullptr" is given, or the
                // std::nullptr_t one is ("enable_if_t<..., std::nullptr_t> = nullptr"): zero. (For a parameter declared "auto" "$M" and its type first.)
                put(m, m->auto_value ? str_lit("$M") : str_lit("$"));
                if (m->auto_value && !put_type(m, canonical(s, arg.type) & ~kQualMask, false)) return false;
                put(m, str_lit("0A@"));
                return true;
            }
            if (vt.kind == TypeKind::MemberPointer && arg.reserved == 0) {
                // A null pointer to a member: a data member's is -1 ("$0?0") but for some classes, a member function's zero ("$0A@").
                // (An argument of a class or a variable template has the fields the class's inheritance model gives such a pointer, "$HA@", "$IA@A@",
                // "$JA@A@?0", "$FA@?0" or "$GA@A@?0", and no type before it where the parameter is declared "auto".)
                u32 model = 0;
                const bool function = type_of(s, canonical(s, vt.a)).kind == TypeKind::Function;
                const bool told = inheritance_model(s, vt.b, &model);
                if (!m->of_function && told && (model >= 2 || (model == 1 && function))) {
                    put(m, function ? (model == 1   ? str_lit("$HA@")
                                       : model == 2 ? str_lit("$IA@A@")
                                                    : str_lit("$JA@A@?0"))
                                    : (model == 2 ? str_lit("$FA@?0") : str_lit("$GA@A@?0")));
                    return true;
                }
                const bool zero = function || (told && model >= 2) || null_data_member_is_zero(s, arg.type);
                // (For a parameter of a function template declared "auto", "$M" and its type first.)
                const bool typed = m->auto_value && m->of_function;
                put(m, typed ? str_lit("$M") : str_lit("$0"));
                if (typed) {
                    if (!put_type(m, canonical(s, arg.type) & ~kQualMask, false)) return false;
                    put(m, '0');
                }
                put(m, zero ? str_lit("A@") : str_lit("?0"));
                return true;
            }
            if (arg.type != 0 && vt.kind != TypeKind::Builtin && vt.kind != TypeKind::Enum) return false;
            if (vt.kind == TypeKind::Builtin && (vt.builtin == Builtin::NullPtr || vt.builtin == Builtin::Float || vt.builtin == Builtin::Double)) return false;
            put(m, str_lit("$0"));
            put_arg_number(m, arg);
            return true;
        }
        case ArgKind::Pack: {
            u32 first = static_cast<u32>(arg.value >> 32);
            u32 count = static_cast<u32>(arg.value);
            if (count == 0) put(m, str_lit("$$V"));
            for (u32 i = 0; i < count; ++i) {
                if (!put_template_arg(m, s->targs.data[first + i], depth + 1)) return false;
            }
            return true;
        }
        case ArgKind::Template: {
            // A class template as the argument of a template template parameter: written as
            // its class would be, its name with no arguments ("UTLinkedListIterator@@").
            const Parser* p = s->p;
            u32 tmpl = static_cast<u32>(arg.value);
            u32 around = static_cast<u32>(arg.value >> 32);
            const Decl& td = p->decls.data[tmpl];
            if (td.kind == DeclKind::AliasTemplate && td.name != 0 && td.name < kNameSpecial) {
                // An alias template: "$$Y" and its name ("TSceneUniformBufferMemberRegistration"
                // given to TExtensibleUniformBuffer), as clang writes it.
                put(m, str_lit("$$Y"));
                put_name(m, ident_text(s, td.name));
                return put_scope(m, tmpl, around);
            }
            if (td.kind != DeclKind::ClassTemplate || td.target == 0 || td.name == 0 || td.name >= kNameSpecial) return false;
            const char* key = sema_class_keyword(s, td.target);
            put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
            put_name(m, ident_text(s, td.name));
            return put_scope(m, tmpl, around);
        }
        default: return false;
    }
}

const char* operator_code(u32 name);

// The name of a template's specialization: "?$", the template's name, its arguments, "@". The
// names and types inside it are numbered apart from those around it. A class template's is
// then one name there, written by its place if it comes again; a function template's is not.
bool put_template_name(Mangler* m, u32 name, u32 inst, bool is_function) {
    Sema* s = m->s;
    const Inst in = s->insts.data[inst];
    // (A class template's specialization already written here is its place again, without writing what it holds: one
    // that holds itself ten times at each of ten levels is no ten billion names.)
    if (!is_function && inst != 0) {
        for (u32 i = 0; i < m->name_count; ++i) {
            if (m->name_insts[i] != inst) continue;
            put(m, static_cast<char>('0' + i));
            return true;
        }
    }
    Mangler outer = *m;
    u64 start = m->out->pos;
    m->name_count = 0;
    m->type_count = 0;
    put(m, str_lit("?$"));
    bool ok = true;
    if (name != 0 && name < kNameSpecial) {
        put_name(m, ident_text(s, name));
    } else if (name == kNameLiteralOperator) {
        ok = outer.literal_suffix.len != 0;
        if (ok) {
            put(m, str_lit("?__K"));
            put_name(m, outer.literal_suffix);
        }
    } else {
        const char* code = operator_code(name);
        ok = code != nullptr;
        if (ok) {
            put(m, '?');
            put(m, str_from_cstr(code));
        }
    }
    // A function template's arguments are those of its own parameters. (A variable
    // template's are its own too where a partial specialization is chosen, which binds others.)
    bool own = is_function && !(in.tmpl != 0 && s->p->decls.data[in.tmpl].kind == DeclKind::VarTemplate);
    u32 first = own ? in.first_bind : in.first_arg;
    u32 count = own ? in.bind_count : in.arg_count;
    // (Its parameters, in order: an argument is written by how its parameter is declared.)
    u32 param = in.tmpl != 0 ? s->p->decls.data[in.tmpl].first_child : 0;
    for (u32 i = 0; i < count && ok; ++i) {
        for (;;) {
            DeclKind kind = param != 0 ? s->p->decls.data[param].kind : DeclKind::TemplateTypeParam;
            if (param == 0 || kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam) break;
            param = s->p->decls.data[param].next;
        }
        m->auto_value = m->auto_inside = false;
        m->of_function = own;
        if (param != 0 && s->p->decls.data[param].kind == DeclKind::TemplateValueParam) {
            const DeclSyntax* sx = syntax_or_null(s, param);
            for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end && !m->auto_value; ++tok) m->auto_value = kw_at(s, tok) == Kw::auto_;
            m->auto_inside = m->auto_value;
            for (u32 tok = m->auto_value ? sx->decl_first : 0; m->auto_value && tok < sx->decl_end; ++tok) {
                const Tok kind = tok_at(s, tok).kind;
                if (kind == Tok::Star || kind == Tok::Amp || kind == Tok::AmpAmp) m->auto_value = false;
            }
        }
        const TArg& arg = s->targs.data[first + i];
        // (One pack after another, "template <class... A, class... B>": which argument is whose.)
        if (arg.kind == ArgKind::Pack && i != 0 && s->targs.data[first + i - 1].kind == ArgKind::Pack) put(m, str_lit("$$Z"));
        if (arg.kind == ArgKind::Pack && static_cast<u32>(arg.value) == 0 && param != 0 && s->p->decls.data[param].kind == DeclKind::TemplateValueParam) {
            // An empty pack of values is "$S" ("$$V" is one of types or templates).
            put(m, str_lit("$S"));
        } else {
            ok = put_template_arg(m, arg, 0);
        }
        if (param != 0) param = s->p->decls.data[param].next;
    }
    m->auto_value = outer.auto_value;
    m->auto_inside = outer.auto_inside;
    m->of_function = outer.of_function;
    put(m, '@');
    std::memcpy(static_cast<void*>(m->names), outer.names, sizeof(outer.names));
    std::memcpy(static_cast<void*>(m->name_insts), outer.name_insts, sizeof(outer.name_insts));
    std::memcpy(static_cast<void*>(m->types), outer.types, sizeof(outer.types));
    m->name_count = outer.name_count;
    m->type_count = outer.type_count;
    if (!ok) return false;
    if (is_function) return true;
    Str whole = Str{reinterpret_cast<const char*>(m->out->base) + start, m->out->pos - start};
    for (u32 i = 0; i < m->name_count; ++i) {
        if (str_eq(m->names[i], whole)) {
            m->out->pos = start;
            put(m, static_cast<char>('0' + i));
            return true;
        }
    }
    if (m->name_count < 10) {
        m->name_insts[m->name_count] = inst;
        m->names[m->name_count++] = whole;
    }
    return true;
}

// A result deduced from the function's body, as it is written: "auto" or "decltype(auto)", its
// qualifiers, and what the declarator puts around it ("const auto& f()", "auto* f()"). The
// function's type holds the deduced result only, so this is read from the words.
struct WrittenResult {
    u32 placeholder;  // 0: not deduced; 1: "auto"; 2: "decltype(auto)"
    u32 quals;        // of the placeholder
    u32 op_count;
    Tok ops[4];       // the declarator's "*", "&" and "&&", innermost first
    u32 op_quals[4];  // a pointer's own qualifiers ("* const")
};
UC_ASSERT_PLAIN_DATA(WrittenResult);

static WrittenResult written_result(Sema* s, u32 fn) {
    WrittenResult w = {};
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return w;
    u32 placeholder = 0;
    u32 quals = 0;
    if (s->p->decls.data[fn].name == kNameConversion) {
        // A conversion function's is written after "operator": "operator auto()",
        // "operator std::integral auto()", "operator const auto&()".
        for (u32 tok = s->p->decls.data[fn].tok + 1; tok < sx->decl_end && !tok_is(s, tok, Tok::LParen); ++tok) {
            Kw k = kw_at(s, tok);
            if (k == Kw::decltype_ && tok + 3 < sx->decl_end && tok_is(s, tok + 1, Tok::LParen) && kw_at(s, tok + 2) == Kw::auto_ &&
                tok_is(s, tok + 3, Tok::RParen)) {
                w.placeholder = 2;
                tok += 3;
            } else if (k == Kw::auto_) {
                w.placeholder = 1;
            } else if (tok_is(s, tok, Tok::Star) || tok_is(s, tok, Tok::Amp) || tok_is(s, tok, Tok::AmpAmp)) {
                if (w.op_count == 4) return WrittenResult{};
                w.ops[w.op_count++] = tok_at(s, tok).kind;
            } else if (k == Kw::const_ || k == Kw::volatile_) {
                u32 q = k == Kw::const_ ? kQualConst : kQualVolatile;
                if (w.op_count != 0) {
                    w.op_quals[w.op_count - 1] |= q;
                } else {
                    w.quals |= q;
                }
            } else if (tok_is(s, tok, Tok::Less)) {
                if (w.placeholder != 0) return WrittenResult{};
                u32 after = skip_template_args(s, tok);
                if (after == 0) return WrittenResult{};
                tok = after - 1;  // (a concept's arguments, "std::convertible_to<int> auto")
            }
        }
        return w.placeholder != 0 ? w : WrittenResult{};
    }
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        Kw k = kw_at(s, tok);
        if (k == Kw::const_) quals |= kQualConst;
        if (k == Kw::volatile_) quals |= kQualVolatile;
        if (k == Kw::decltype_ && tok + 3 < sx->spec_end && tok_is(s, tok + 1, Tok::LParen) && kw_at(s, tok + 2) == Kw::auto_ &&
            tok_is(s, tok + 3, Tok::RParen)) {
            placeholder = 2;
            tok += 3;
        } else if (k == Kw::auto_) {
            placeholder = 1;
        } else if ((k == Kw::declspec || k == Kw::attribute || k == Kw::alignas_) && tok + 1 < sx->spec_end &&
                   tok_is(s, tok + 1, Tok::LParen)) {
            // "__declspec(dllexport) auto f()": the group says nothing of the result.
            u32 depth = 0;
            for (++tok; tok < sx->spec_end; ++tok) {
                if (tok_is(s, tok, Tok::LParen)) ++depth;
                if (tok_is(s, tok, Tok::RParen) && --depth == 0) break;
            }
        } else if (tok_is(s, tok, Tok::LParen) || tok_is(s, tok, Tok::Less)) {
            return w;  // inside something else: not a placeholder result
        }
    }
    if (placeholder == 0) return w;
    // The declarator: operators before the name; and after the parameters, "->" makes the result
    // the one written there instead.
    u32 name_tok = s->p->decls.data[fn].tok;
    u32 depth = 0;
    for (u32 tok = sx->decl_first; tok < sx->decl_end; ++tok) {
        if (tok < name_tok) {
            if (tok_is(s, tok, Tok::Star) || tok_is(s, tok, Tok::Amp) || tok_is(s, tok, Tok::AmpAmp)) {
                if (w.op_count == 4) return WrittenResult{};
                w.ops[w.op_count++] = tok_at(s, tok).kind;
            } else if (kw_at(s, tok) == Kw::const_ && w.op_count != 0) {
                w.op_quals[w.op_count - 1] |= kQualConst;
            }
            continue;
        }
        if (tok_is(s, tok, Tok::LParen)) ++depth;
        if (tok_is(s, tok, Tok::RParen) && depth != 0) --depth;
        // (Not the "->" of "operator->", which is the function's name.)
        if (depth == 0 && tok_is(s, tok, Tok::Arrow) && !(tok > 0 && kw_at(s, tok - 1) == Kw::operator_)) return WrittenResult{};
    }
    w.placeholder = placeholder;
    w.quals = quals;
    return w;
}

// The written result of a function template's instance: "auto" is "_P" and "decltype(auto)"
// "_T", returned by value written as a class is, with its qualifiers first ("?A_P").
static void put_written_result(Mangler* m, const WrittenResult& w) {
    if (w.op_count == 0) {
        put(m, '?');
        put(m, qualifier_code(w.quals));
    }
    for (u32 i = w.op_count; i-- > 0;) {
        if (w.ops[i] == Tok::Star) {
            put(m, (w.op_quals[i] & kQualConst) && i + 1 < w.op_count ? 'Q' : 'P');
        } else if (w.ops[i] == Tok::Amp) {
            put(m, 'A');
        } else {
            put(m, '$');
            put(m, '$');
            put(m, 'Q');
        }
        put(m, 'E');
        put(m, qualifier_code(i == 0 ? w.quals : w.op_quals[i - 1]));
    }
    put(m, '_');
    put(m, w.placeholder == 1 ? 'P' : 'T');
}

static QualType written_sugar_off(Sema* s, QualType type);

// A function type after "P6" or the function's kind: calling convention, return type, the
// parameters and "Z". `special` for a constructor or destructor, which returns nothing: "@".
// `fn` is the declaration, where there is one: a parameter that is a pointer keeps the
// qualifiers it is declared with ("T* const p" is "Q"), which the function's type does not hold.
bool put_function(Mangler* m, const Type& ft, bool special, u32 fn, bool templated, bool in_type) {
    Sema* s = m->s;
    put(m, (ft.flags & kTypeVectorcall) ? 'Q' : 'A');  // __cdecl, the one convention on x64 beside __vectorcall
    WrittenResult deduced = fn != 0 && !special ? written_result(s, fn) : WrittenResult{};
    if (special || (deduced.placeholder != 0 && !templated)) {
        // (A function whose result is deduced, "auto f()", and is not a template's: "@" too.)
        put(m, '@');
    } else if (deduced.placeholder != 0) {
        put_written_result(m, deduced);
    } else {
        QualType result = canonical(s, ft.a);
        const Type rc = type_of(s, result);
        // (Written as the function type has it, when that is the type as written.)
        QualType written_result = canonical(s, ft.a) == result ? ft.a : result;
        // A class or an enum returned by value is written with its qualifiers before it.
        // So is any other type returned with qualifiers: "const int f()" is "?BH".
        // (Not a pointer: its own qualifiers are its code, "int* const f()" is "QEAH". Nor
        // void: "const void f()" is "X", as clang-cl has it, ImmediatePhysics' GetManifoldPointData.)
        bool is_void = rc.kind == TypeKind::Builtin && rc.builtin == Builtin::Void;
        if (rc.kind == TypeKind::Record || rc.kind == TypeKind::Closure || rc.kind == TypeKind::Enum || rc.kind == TypeKind::Vector ||
            (rc.kind != TypeKind::Pointer && !is_void && (qt_quals(result) & (kQualConst | kQualVolatile)) != 0)) {
            put(m, '?');
            put(m, qualifier_code(qt_quals(result)));
        }
        if (!put_type(m, written_result, false)) return false;
    }
    if (ft.c == 0 && !(ft.flags & kTypeVariadic)) {
        put(m, 'X');
    } else {
        const Parser* p = s->p;
        u32 declared = fn != 0 ? p->decls.data[fn].first_child : 0;
        const QualType as_declared = fn != 0 ? decl_type(s, fn, m->inst) : 0;
        const Type dt = as_declared != 0 ? type_of(s, as_declared) : Type{};
        if (fn != 0 && has_explicit_object_param(p, fn)) put(m, str_lit("_V"));  // ("int f(this S s)": what tells it from a static "int f(S s)")
        for (u32 i = 0; i < ft.c; ++i) {
            // The parameter's own declaration, in order, if the function has them.
            while (declared != 0 && (p->decls.data[declared].kind != DeclKind::Param || p->scopes.data[p->decls.data[declared].scope].owner != fn)) {
                declared = p->decls.data[declared].next;
            }
            u32 own = 0;
            // (A function type's own parameter, with no declaration: the qualifiers its type is
            // written with, which only a type as written keeps; see written_function.)
            if (fn == 0) own = qt_quals(canonical(s, s->type_lists.data[ft.b + i])) & (kQualConst | kQualVolatile | kQualRestrict);
            QualType raw = s->type_lists.data[ft.b + i];
            if (declared != 0) {
                QualType written = decl_type(s, declared, m->inst);
                if (written != 0 && !is_unresolved(s, written)) raw = written;
                if (written != 0 && !is_unresolved(s, written)) own = qt_quals(canonical(s, written)) & (kQualConst | kQualVolatile | kQualRestrict);
                // "T a[]" is "T* const a" in a name.
                if (written != 0 && !is_unresolved(s, written) && canonical_type(s, written).kind == TypeKind::Array) own |= kQualConst;
                // Its declared type is the pointer already: the brackets after its name say.
                const Decl& pd = p->decls.data[declared];
                // (Or after the parentheses around it, "V(Transform)[3]".)
                u32 after_name = pd.tok + 1;
                if (pd.name != 0 && pd.tok > 0 && tok_is(s, pd.tok - 1, Tok::LParen) && after_name < p->toks.count && tok_is(s, after_name, Tok::RParen)) ++after_name;
                // (Not an attribute after its name, "const C* p [[clang::lifetimebound]]".)
                bool attribute = after_name + 1 < p->toks.count && tok_is(s, after_name + 1, Tok::LSquare);
                if (pd.name != 0 && after_name < p->toks.count && tok_is(s, after_name, Tok::LSquare) && !attribute) own |= kQualConst;
                // "T& __restrict x": a reference's type keeps no qualifier, so the word is
                // looked for where the parameter is declared.
                const DeclSyntax* psx = syntax_or_null(s, declared);
                bool is_ref = written != 0 && !is_unresolved(s, written) &&
                              (canonical_type(s, written).kind == TypeKind::LValueRef || canonical_type(s, written).kind == TypeKind::RValueRef);
                for (u32 tok = psx != nullptr && is_ref ? psx->decl_first : 0; psx != nullptr && is_ref && tok < psx->decl_end; ++tok) {
                    if (kw_at(s, tok) == Kw::restrict_) own |= kQualRestrict;
                }
                declared = p->decls.data[declared].next;
            }
            // (An array, "const uuid_t u" or a "T u" with T an array: a const pointer, which adjust_parameter keeps.)
            if (dt.kind == TypeKind::Function && i < dt.c && (qt_quals(s->type_lists.data[dt.b + i]) & kQualConst) != 0 && canonical_type(s, s->type_lists.data[dt.b + i]).kind == TypeKind::Pointer) own |= kQualConst;
            // A parameter's own qualifiers are dropped, but for a pointer's, which the name
            // keeps ("T* const p" is "Q"); an array is a pointer to its element and a function
            // a pointer to it.
            // (A pointer's or a reference's __restrict stays: it is written after the "E".)
            QualType listed = canonical(s, s->type_lists.data[ft.b + i]);
            QualType param = (listed & ~kQualMask) | (qt_quals(listed) & kQualRestrict);
            const Type pc = type_of(s, param);
            if (pc.kind == TypeKind::Array) {
                param = canonical(s, type_pointer(s, pc.a));
                own |= kQualConst;
            }
            if (canonical_type(s, raw).kind == TypeKind::Array) {
                const Type array = type_of(s, written_sugar_off(s, raw));
                if (array.kind == TypeKind::Array) raw = type_pointer(s, array.a);
            }
            if (pc.kind == TypeKind::Function) param = canonical(s, type_pointer(s, param));
            // An earlier parameter of the same type is named by its place. The same type as it
            // is declared: "size_t" and "const size_t" are two, though both are written "_K".
            QualType key = param | own;
            bool seen = false;
            for (u32 k = 0; k < m->type_count && !seen; ++k) {
                if (m->types[k] == key) {
                    put(m, static_cast<char>('0' + k));
                    seen = true;
                }
            }
            if (seen) continue;
            // (A pointer to a function is written as the parameter is, so that the function's
            // own parameters keep their qualifiers; see written_function.)
            bool as_written = (canonical(s, raw) & ~kQualMask) == (param & ~kQualMask);
            QualType written = type_of(s, param).kind == TypeKind::Pointer ? (as_written ? (raw & ~kQualMask) | own : key)
                                                                              : (as_written ? raw & ~kQualMask : param) | (own & kQualRestrict);
            u64 before = m->out->pos;
            if (!put_type(m, written, false)) return false;
            if (m->out->pos - before > 1 && m->type_count < 10) m->types[m->type_count++] = key;
        }
        put(m, (ft.flags & kTypeVariadic) ? 'Z' : '@');
    }
    // (A function type that does not throw, as a pointer's or reference's, ends "_E" for the "Z";
    // a function's own name does not say it.)
    if (in_type && (ft.flags & kTypeNoexcept)) {
        put(m, str_lit("_E"));
    } else {
        put(m, 'Z');
    }
    return true;
}

// Whether a lambda's call operator is one whose name is followed, where "-> T" is written in it:
// `arrow` (0 for none, or for "-> auto"), and whether it is mutable.
static bool lambda_call_shape(Sema* s, u32 lambda, u32* arrow, bool* is_mutable) {
    u32 limit = s->p->toks.count;
    u32 tok = skip_group(s, s->p->nodes.data[lambda].tok, limit);
    if (tok < limit && tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, limit);
    for (u32 steps = 0; tok < limit && steps < 256; ++tok, ++steps) {
        const PpToken& t = tok_at(s, tok);
        if (t.kind == Tok::LBrace) {
            if (*arrow != 0 && kw_at(s, *arrow + 1) == Kw::auto_ && *arrow + 2 == tok) *arrow = 0;
            return true;
        }
        if (kw_of(t) == Kw::mutable_) *is_mutable = true;
        if (t.kind == Tok::Arrow && *arrow == 0) *arrow = tok;
        if (t.kind == Tok::LParen || t.kind == Tok::LSquare) tok = skip_group(s, tok, limit) - 1;
    }
    return false;
}

// Whether parameter `param` is declared with "auto".
static bool names_auto(Sema* s, u32 param) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) == Kw::auto_) return true;
    }
    return false;
}

// What the "auto" of a lambda's parameter stands for where the parameter's type is `arg`: X for "auto", "auto&" and "const auto&" of
// an X, and "auto&&" of an rvalue; X& for "auto&&" of an lvalue. Of a pack, each element's (added to Sema::targs).
static TArg auto_argument(Sema* s, u32 param, TArg arg) {
    if (arg.kind == ArgKind::Pack) {
        TArg pack = arg;
        pack.value = (u64{s->targs.count} << 32) | pack_count(arg);
        for (u32 i = 0; i < pack_count(arg); ++i) {
            const TArg element = s->targs.data[pack_first(arg) + i];
            s->targs.push(auto_argument(s, param, element));
        }
        return pack;
    }
    if (arg.kind != ArgKind::Type) return arg;
    const DeclSyntax* sx = syntax_or_null(s, param);
    bool is_const = false;
    bool forwards = false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) is_const = is_const || kw_at(s, tok) == Kw::const_;
    for (u32 tok = sx->decl_first; tok < sx->decl_end; ++tok) forwards = forwards || tok_is(s, tok, Tok::AmpAmp);
    const Type t = canonical_type(s, arg.type);
    if (t.kind == TypeKind::RValueRef || (t.kind == TypeKind::LValueRef && !forwards)) arg.type = canonical(s, t.a);
    if (is_const) arg.type = canonical(s, arg.type) & ~u32{kQualConst};
    return arg;
}

// The whole name of the call operator of the lambda at `lambda` (not generic), in `inst`:
// "??R<lambda_1>@?1??f@@YAHXZ@" and its type, as cl.exe writes it: "QEBA@" (the result is not written, deduced or not; clang has "?A?<auto>@@"
// for a deduced one; "QEAA" for a mutable one), its parameters, and "Z" ("XZ" for none).
// With `generic`, a generic lambda's too: one name for all of its instances, "??$?R<auto>@"
// and "<auto>@" for each parameter whose type is "auto" (clang names each instance apart, from
// its arguments, which the class is not told of here). For a class declared in its body, which
// is one class for all of them.
bool put_lambda_call(Mangler* m, u32 lambda, u32 inst, bool generic = false, u32 bind = 0) {
    Sema* s = m->s;
    const Parser* p = s->p;
    u32 arrow = 0;
    bool is_mutable = false;
    if (!lambda_call_shape(s, lambda, &arrow, &is_mutable)) return false;
    bool is_generic = false;
    {
        const Node& ln = p->nodes.data[lambda];
        u32 param = ln.ref;
        for (u32 i = 0; i < ln.op && !is_generic; ++i, param = p->decls.data[param].next) {
            QualType type = param != 0 ? decl_type(s, param, inst) : 0;
            is_generic = type == 0 || is_unresolved(s, type);
        }
        u32 written_less = skip_group(s, ln.tok, p->toks.count);
        if (written_less < p->toks.count && tok_is(s, written_less, Tok::Less)) is_generic = true;
    }
    // (The instance of its body for one call's types, which a class declared there is in: "??$?RH@", as clang has it.)
    const u32 params = inst != 0 && is_generic ? s->insts.data[inst].call_params : 0;
    bool bound = false;
    if (params != 0) {
        const u32 first = s->call_params.data[params - 1];
        u32 own[8] = {};
        const u32 own_count = lambda_template_params(s, lambda, own, 8);
        for (u32 param = p->nodes.data[lambda].ref, i = 0; param != 0 && i < p->nodes.data[lambda].op && !bound; param = p->decls.data[param].next, ++i) bound = param == first;
        for (u32 i = 0; i < own_count && !bound; ++i) bound = own[i] == first;
    }
    // (Or its instance for one element of an expansion that repeats the lambda: named by that too, so that each has a name.)
    bool of_element = false;
    const u32 element_params = inst != 0 ? s->insts.data[inst].call_params : 0;
    if (element_params != 0) {
        u32 packs[8] = {};
        const u32 pack_total = lambda_unexpanded_packs(s, lambda, packs, 8);
        const u32 bind_count = s->insts.data[inst].bind_count;
        for (u32 i = 0; i < pack_total && !of_element; ++i) of_element = packs[i] == s->call_params.data[element_params - 1 + bind_count - 1];
    }
    if (is_generic && !generic && !bound) return false;
    const u32 call = inst;
    if (bound || of_element) {
        put(m, str_lit("??$?R"));
        const Inst in = s->insts.data[inst];
        // (A template's arguments have names and types numbered of their own.)
        const Mangler outer = *m;
        m->name_count = 0;
        m->type_count = 0;
        for (u32 pass = 0; pass < 2; ++pass) {
            // Those written, "[]<class T>", then what each "auto" is.
            for (u32 k = 0; k < in.bind_count; ++k) {
                const u32 param = s->call_params.data[in.call_params - 1 + k];
                if ((p->decls.data[param].kind == DeclKind::Param) != (pass == 1)) continue;
                TArg arg = s->targs.data[in.first_bind + k];
                if (pass == 1 && (p->decls.data[param].flags & kDeclPack) && arg.kind == ArgKind::Type) arg.type = canonical(s, arg.type);
                else if (pass == 1 && names_auto(s, param)) arg = auto_argument(s, param, arg);
                else if (pass == 1) continue;
                if (!put_template_arg(m, arg, 0)) return false;
            }
        }
        std::memcpy(static_cast<void*>(m->names), outer.names, sizeof(outer.names));
        std::memcpy(static_cast<void*>(m->name_insts), outer.name_insts, sizeof(outer.name_insts));
        std::memcpy(static_cast<void*>(m->types), outer.types, sizeof(outer.types));
        m->name_count = outer.name_count;
        m->type_count = outer.type_count;
        put(m, '@');
        inst = in.parent;
    } else {
        put(m, is_generic ? str_lit("??$?R<auto>@") : str_lit("??R"));
    }
    // (The instance of a body around it for one call's types is no part of its class: `bind` is.)
    while (bind != 0 && inst != 0 && s->insts.data[inst].call_params != 0) inst = s->insts.data[inst].parent;
    // (Its names and types are numbered with those around it, as clang's are, and the ones it
    // adds count after it: "?Visit@V@?1???R<lambda_0>@?0??0P@@UEAA_NPEB_W_N@Z@QEBA?A?<auto>@@XZ@UEAA_N01@Z".)
    u64 at = m->out->pos;
    if (!put_type(m, type_closure(s, lambda, inst, bind), false) || m->out->pos <= at + 1) return false;
    // (The class's name without the "V" that makes it a type.)
    char* text = reinterpret_cast<char*>(m->out->base) + at;
    std::memmove(text, text + 1, m->out->pos - at - 1);
    --m->out->pos;
    // (What it returns, when written, is "@" as clang has it.)
    put(m, is_mutable ? str_lit("QEAA") : str_lit("QEBA"));
    // (A result that is deduced is written as "@", as cl.exe does; clang writes "?A?<auto>@@".)
    put(m, '@');
    const Node& ln = p->nodes.data[lambda];
    u32 param = ln.ref;
    u32 written = 0;
    const auto put_parameter = [&](QualType type) {
        ++written;
        // A type written before, of more than one character, is written by its place.
        QualType key = canonical(s, type);
        bool seen = false;
        for (u32 k = 0; k < m->type_count && !seen; ++k) {
            if (m->types[k] == key) {
                put(m, static_cast<char>('0' + k));
                seen = true;
            }
        }
        if (seen) return true;
        u64 before = m->out->pos;
        if (!put_type(m, key, true)) return false;
        if (m->out->pos - before > 1 && m->type_count < 10) m->types[m->type_count++] = key;
        return true;
    };
    for (u32 i = 0; i < ln.op; ++i, param = p->decls.data[param].next) {
        QualType type = param != 0 ? decl_type(s, param, call) : 0;
        TArg given = {};
        if (bound && (type == 0 || is_unresolved(s, type)) && find_whole_binding(s, call, param, &given)) {
            if (given.kind == ArgKind::Pack) {
                // (A pack: a parameter for each of its elements.)
                for (u32 k = 0; k < pack_count(given); ++k) {
                    const TArg element = s->targs.data[pack_first(given) + k];
                    if (element.kind != ArgKind::Type || element.type == 0 || !put_parameter(element.type)) return false;
                }
                continue;
            }
            if (given.kind == ArgKind::Type) type = given.type;
        }
        if (type == 0 || is_unresolved(s, type)) {
            if (!is_generic) return false;
            put(m, str_lit("<auto>@"));
            ++written;
            continue;
        }
        if (!put_parameter(type)) return false;
    }
    put(m, written == 0 ? str_lit("XZ") : str_lit("@Z"));
    return true;
}

// Which of the local classes and enums of its name whose innermost function or lambda scope is `sc`
// the one `cls` is, from 1, in the order they are declared. (Remembered: it is asked for each time
// the type is part of a name, and goes over every declaration before it.)
static u32 local_number(Sema* s, u32 cls, u32 sc) {
    const Parser* p = s->p;
    if (const u32* known = s->local_numbers.find(cls)) return *known;
    const Decl& d = p->decls.data[cls];
    u32 number = 0;
    for (u32 x = 1; x <= cls; ++x) {
        const Decl& other = p->decls.data[x];
        if (other.kind != d.kind || other.name != d.name || !(other.flags & kDeclLocal) || (other.kind == DeclKind::Class && tag_key(s, x) != x)) continue;
        u32 at = other.scope;
        while (at > 1 && p->scopes.data[at].kind == ScopeKind::Block) at = p->scopes.data[at].parent;
        if (at == sc) ++number;
    }
    s->local_numbers.put(cls, number);
    return number;
}

// What follows the name of a class declared in a function: "?", a number and "?", and the
// function's whole name. `cls` is the class, `inst` the instance it is in.
bool put_local_home(Mangler* m, u32 cls, u32 inst) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[cls];
    u32 sc = d.scope;
    while (sc > 1 && p->scopes.data[sc].kind != ScopeKind::Function) {
        if (p->scopes.data[sc].kind != ScopeKind::Block) return false;  // (in a class in the function, or a lambda)
        sc = p->scopes.data[sc].parent;
    }
    // (A lambda with no parameters has its body in its captures' scope, unmarked.)
    bool captures = sc > 1 && p->scopes.data[sc].owner == 0 && p->lambda_scopes.find(sc) != nullptr;
    if (sc > 1 && (p->scopes.data[sc].reserved == kScopeOfLambda || captures)) {
        // In a lambda's body: its call operator is the function. (The class and the lambda are
        // this file's own.)
        const u32* lambda = p->lambda_scopes.find(sc);
        if (lambda == nullptr) return false;
        const u32 number = local_number(s, cls, sc);
        put(m, '?');
        put_number(m, static_cast<i64>(number) + 1);
        put(m, '?');
        return put_lambda_call(m, *lambda, inst, true);
    }
    u32 function = sc > 1 ? p->scopes.data[sc].owner : 0;
    if (function == 0 || p->decls.data[function].kind != DeclKind::Function || p->decls.data[function].init == 0) return false;
    const Decl& fd = p->decls.data[function];
    const DeclSyntax* fx = syntax_or_null(s, function);
    bool shared = inst != 0 || (fd.flags & kDeclTemplated) != 0 || p->scopes.data[fd.scope].kind == ScopeKind::Class;
    for (u32 tok = fx != nullptr ? fx->spec_first : 0; fx != nullptr && tok < fx->spec_end && !shared; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::Less || kind == Tok::LParen) break;
        Kw k = kw_at(s, tok);
        shared = k == Kw::inline_ || k == Kw::constexpr_ || k == Kw::forceinline;
    }
    u32 number = 0;
    // (A class with no name in a function no other object file defines, a member function
    // defined outside its class too: which of the function's classes with no name it is, as
    // clang numbers them. In one that is inline or a template's, the number of its scope, as a
    // named one's.)
    bool typedef_named = d.name == 0 && (d.flags & kDeclTypedefName) != 0 && d.target != 0;
    bool every_file = false;  // whether other object files may define the function too
    if (!typedef_named) {
        bool inline_member = p->scopes.data[fd.scope].kind == ScopeKind::Class && fd.parent == p->scopes.data[fd.scope].owner;
        bool written_inline = false;
        for (u32 tok = fx != nullptr ? fx->spec_first : 0; fx != nullptr && tok < fx->spec_end && !written_inline; ++tok) {
            Tok kind = tok_at(s, tok).kind;
            if (kind == Tok::Less || kind == Tok::LParen) break;
            Kw k = kw_at(s, tok);
            written_inline = k == Kw::inline_ || k == Kw::constexpr_ || k == Kw::forceinline;
        }
        every_file = inst != 0 || (fd.flags & kDeclTemplated) != 0 || inline_member || written_inline;
        if (d.name == 0) shared = every_file;
    }
    if (typedef_named) {
        // (Counted among those of its typedef's name, as cl.exe does: the first.)
        number = 1;
    } else if (shared) {
        u32 opened = 0;
        if (!scope_of_local(p, fd.init, cls, 0, &opened, &number, 0) || number == 0) {
            // (Declared by its use in an expression, "get<once<class first_call>>()": no statement declares it, so clang gives it no
            // scope's number, 0, and in a function of this file alone, its number among those of its name.)
            if (d.name == 0 || (d.flags & kDeclDefinition)) return false;
            number = every_file ? 0 : local_number(s, cls, sc);
        }
    } else {
        number = local_number(s, cls, sc);
    }
    put(m, '?');
    put_number(m, static_cast<i64>(number) + 1);
    put(m, '?');
    return mangle_function_part(m, function, inst);
}

// `type` without the names it is written with: typedefs, "using" aliases and written names.
static QualType written_sugar_off(Sema* s, QualType type) {
    for (u32 steps = 0; steps < 32; ++steps) {
        const Type t = type_of(s, type);
        if (t.kind == TypeKind::Typedef) type = t.b;
        else if (t.kind == TypeKind::Written) type = t.a;
        else break;
    }
    return type;
}

// For `type`, a pointer or reference to a function, perhaps through typedefs: the function type
// as written, whose parameters keep their own qualifiers; else `canon`, the canonical one.
static Type written_function(Sema* s, QualType type, TypeKind kind, const Type& canon) {
    QualType at = written_sugar_off(s, type);
    if (type_of(s, at).kind != kind) return canon;
    const Type written = type_of(s, written_sugar_off(s, type_of(s, at).a));
    if (written.kind != TypeKind::Function || written.c != canon.c || written.flags != canon.flags) return canon;
    return written;
}

// The element of the array `type`, whose canonical element is `element`, as written: a pointer to a function, whose
// parameters keep their own qualifiers.
static QualType written_element(Sema* s, QualType type, QualType element) {
    const TypeKind kind = canonical_type(s, element).kind;
    if (kind != TypeKind::Pointer && kind != TypeKind::MemberPointer) return element;
    QualType at = written_sugar_off(s, type);
    while (type_of(s, at).kind == TypeKind::Array) at = written_sugar_off(s, type_of(s, at).a);
    return canonical(s, at & ~kQualMask) == (element & ~kQualMask) ? (at & ~kQualMask) | qt_quals(element) : element;
}

// What `type`, a pointer, a reference or a pointer to a member (`kind`), leads to as written, where its canonical one is `pointee`.
static QualType written_pointee(Sema* s, QualType type, TypeKind kind, QualType pointee) {
    const Type outer = type_of(s, written_sugar_off(s, type));
    return outer.kind == kind && canonical(s, outer.a) == pointee ? outer.a : pointee;
}

// What qualifies a member a pointer to a member points to: an array's are its element's.
u32 member_qualifiers(Sema* s, QualType member) {
    for (u32 depth = 0; type_of(s, member).kind == TypeKind::Array && depth < 16; ++depth) member = canonical(s, type_of(s, member).a);
    return qt_quals(member);
}

// The element of an array whose bounds are written, with qualifiers `quals`: "$$C" and them before it, or in its own letter
// where it is a pointer ("D* const (&)[13]" is "AEAY0N@QEAUD@@").
bool put_array_element(Mangler* m, QualType element, u32 quals) {
    const TypeKind kind = canonical_type(m->s, element).kind;
    if (kind == TypeKind::Pointer || kind == TypeKind::MemberPointer) return put_type(m, element | (quals & (kQualConst | kQualVolatile)), false);
    if (quals & (kQualConst | kQualVolatile)) {
        put(m, str_lit("$$C"));
        put(m, qualifier_code(quals));
    }
    return put_type(m, element & ~kQualMask, false);
}

// An array pointed to: "AY", how many bounds it has, each bound, the element, with "$$C" and its
// qualifiers before one that has them. ("A" is not written for a member's: its own letter is.) `written`: the array as written.
bool put_array_pointed(Mangler* m, QualType array, QualType written, bool of_member) {
    Sema* s = m->s;
    u64 bounds[8] = {};
    u32 count = 0;
    QualType element = array;
    for (;;) {
        const Type ec = type_of(s, element);
        if (ec.kind != TypeKind::Array) break;
        // (Only the first bound can be left out: "T (&)[]", written as a bound of 0.)
        if (count == 8 || ((ec.flags & kTypeIncomplete) && count != 0)) return false;
        bounds[count++] = (ec.flags & kTypeIncomplete) ? 0 : ec.b;
        element = canonical(s, ec.a);
    }
    put(m, of_member ? str_lit("Y") : str_lit("AY"));
    put_number(m, count);
    for (u32 i = 0; i < count; ++i) put_number(m, static_cast<i64>(bounds[i]));
    return put_array_element(m, written_element(s, written, element), qt_quals(element));
}

bool put_type(Mangler* m, QualType type, bool is_parameter) {
    Sema* s = m->s;
    const Parser* p = s->p;
    QualType q = canonical(s, type);
    const Type c = type_of(s, q);
    switch (c.kind) {
        case TypeKind::Builtin: {
            if (c.builtin == Builtin::BitInt || c.builtin == Builtin::UBitInt) {
                // C23's _BitInt(N) is a template-id in the namespace __clang: "U?$_BitInt@$06@__clang@@" for _BitInt(7), "_UBitInt" if unsigned,
                // the width written as a template argument is.
                char text[40] = {};
                u32 length = 0;
                const char* head = c.builtin == Builtin::BitInt ? "?$_BitInt@$0" : "?$_UBitInt@$0";
                for (; head[length] != 0; ++length) text[length] = head[length];
                u64 n = c.a;
                if (n >= 1 && n <= 10) {
                    text[length++] = static_cast<char>('0' + (n - 1));
                } else {
                    char digits[16] = {};
                    u32 count = 0;
                    for (; n != 0; n >>= 4) digits[count++] = static_cast<char>('A' + (n & 15));
                    while (count != 0) text[length++] = digits[--count];
                    text[length++] = '@';
                }
                // (The text is copied: a name that came before is told apart by what it says.)
                char* kept = static_cast<char*>(arena_push(&s->scratch, length, 1));
                for (u32 i = 0; i < length; ++i) kept[i] = text[i];
                put(m, 'U');
                put_name(m, Str{kept, length});
                put_name(m, str_lit("__clang"));
                put(m, '@');
                return true;
            }
            if (c.builtin == Builtin::Float16 || c.builtin == Builtin::BFloat16) {
                // (Named as structs "__clang::_Float16" and "__clang::__bf16".)
                put(m, 'U');
                put_name(m, c.builtin == Builtin::Float16 ? str_lit("_Float16") : str_lit("__bf16"));
                put_name(m, str_lit("__clang"));
                put(m, '@');
                return true;
            }
            const char* code = builtin_code(c.builtin);
            if (code == nullptr) return false;
            put(m, str_from_cstr(code));
            return true;
        }
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: {
            QualType pointee = canonical(s, c.a);
            const Type pc = type_of(s, pointee);
            if (c.kind == TypeKind::Pointer) {
                // "P" a pointer, "Q" a const one, "R" volatile, "S" both.
                u32 own = is_parameter ? 0 : qt_quals(q);
                put(m, static_cast<char>('P' + ((own & kQualConst) ? 1 : 0) + ((own & kQualVolatile) ? 2 : 0)));
            } else if (c.kind == TypeKind::LValueRef) {
                put(m, 'A');
            } else {
                put(m, str_lit("$$Q"));
            }
            if (pc.kind == TypeKind::Function) {
                if (pc.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue)) return false;
                put(m, '6');
                // (The function type as written, not the canonical one: MSVC keeps a pointer
                // parameter's own qualifiers in it, "void (*)(void* const)" is "P6AXQEAX@Z".)
                return put_function(m, written_function(s, type, c.kind, pc), false, 0, false, true);
            }
            if (!(c.flags & kTypePointer32)) put(m, 'E');  // a 64-bit pointer
            if (qt_quals(q) & kQualRestrict) put(m, 'I');  // __restrict
            // (What it points to as written: see written_function.)
            const QualType at = written_pointee(s, type, c.kind, pointee);
            if (pc.kind == TypeKind::Array) return put_array_pointed(m, pointee, at, false);
            put(m, qualifier_code(qt_quals(pointee)));
            // A pointer pointed to says its own qualifiers again, in its letter.
            return put_type(m, pc.kind == TypeKind::Pointer || pc.kind == TypeKind::MemberPointer ? at : at & ~kQualMask, false);
        }
        case TypeKind::MemberPointer: {
            // A pointer to a member: "P" (its own qualifiers as a pointer's), then for a
            // function "8", the class, how "this" is qualified and the function; for an
            // object "E", "Q" (or what qualifies the member), the class and the type.
            QualType member = canonical(s, c.a);
            const Type mc = type_of(s, member);
            const Type cls = canonical_type(s, c.b);
            // (Of a lambda's class too: "&F::operator()" of a lambda's F.)
            if (cls.kind != TypeKind::Record && cls.kind != TypeKind::Closure) return false;
            u32 own = is_parameter ? 0 : qt_quals(q);
            put(m, static_cast<char>('P' + ((own & kQualConst) ? 1 : 0) + ((own & kQualVolatile) ? 2 : 0)));
            bool function = mc.kind == TypeKind::Function;
            if (function) {
                put(m, '8');
            } else {
                put(m, 'E');
                u32 mq = member_qualifiers(s, member);
                put(m, static_cast<char>('Q' + ((mq & kQualConst) ? 1 : 0) + ((mq & kQualVolatile) ? 2 : 0)));
            }
            // (The class as a type is named with a letter for its key first, which is not written here.)
            u64 at = arena_pos(m->out);
            if (!put_type(m, canonical(s, c.b) & ~kQualMask, false)) return false;
            u64 end = arena_pos(m->out);
            if (end <= at) return false;
            char* text = reinterpret_cast<char*>(m->out->base) + at;
            std::memmove(text, text + 1, end - at - 1);
            arena_reset_to(m->out, end - 1);
            const QualType leads_to = function ? member : written_pointee(s, type, c.kind, member);
            if (mc.kind == TypeKind::Array) return put_array_pointed(m, member, leads_to, true);
            // (A pointer says its own qualifiers again, in its letter: "int* const S::*" is "PERS@@QEAH".)
            if (!function)
                return put_type(m, mc.kind == TypeKind::Pointer || mc.kind == TypeKind::MemberPointer ? leads_to : member & ~kQualMask, false);
            put(m, 'E');
            // (A reference qualifier, "void (C::*)() const&": 'G' for &, 'H' for &&, before how "this" is qualified.)
            if (mc.flags & kTypeRefLValue) put(m, 'G');
            if (mc.flags & kTypeRefRValue) put(m, 'H');
            put(m, static_cast<char>('A' + ((mc.flags & kTypeConst) ? 1 : 0) + ((mc.flags & kTypeVolatile) ? 2 : 0)));
            return put_function(m, written_function(s, type, TypeKind::MemberPointer, mc), false, 0, false, true);
        }
        case TypeKind::Record:
        case TypeKind::Enum: {
            const Decl& d = p->decls.data[c.a];
            // "typedef struct { ... } X;", "typedef enum { ... } E;": it goes by the typedef's name.
            bool by_typedef = d.name == 0 && (d.flags & kDeclTypedefName) != 0 && d.target != 0;
            u32 own_name = by_typedef ? d.target : d.name;
            Str unnamed = {};
            if (own_name == 0 && c.kind == TypeKind::Enum && !by_typedef) {
                // An enum with no name, "enum { INDEX_NONE = -1 };": "<unnamed-enum-" and its
                // first enumerator's name, as clang names it. (In a class template's instance,
                // "Traits<T>::GameThreadOnly", that instance is its scope.)
                u32 def = tag_definition(s, c.a);
                u32 first = 0;
                for (u32 e = def != 0 ? p->decls.data[def].first_child : 0; e != 0 && first == 0; e = p->decls.data[e].next) {
                    if (p->decls.data[e].kind == DeclKind::Enumerator && p->decls.data[e].name != 0 && p->decls.data[e].name < kNameSpecial) first = e;
                }
                Str by_variable = unnamed_enum_variable_name(s, c.a);
                if (by_variable.len != 0) {
                    put(m, str_lit("W4"));
                    put_name(m, by_variable);
                    if (c.d == 0 && shared_namespace(p, d.scope)) put_own_mark(m);
                    return put_scope(m, c.a, c.d);
                }
                if (first == 0) return false;
                Str enumerator = ident_text(s, p->decls.data[first].name);
                u64 length = 15 + enumerator.len + 1;
                char* text = static_cast<char*>(arena_push(&s->scratch, length, 1));
                std::memcpy(text, "<unnamed-enum-", 14);
                std::memcpy(text + 14, enumerator.data, enumerator.len);
                text[14 + enumerator.len] = '>';
                unnamed = Str{text, 15 + enumerator.len};
                put(m, str_lit("W4"));
                put_name(m, unnamed);
                if ((d.flags & kDeclLocal) && p->scopes.data[d.scope].kind != ScopeKind::Class) {
                    // (Declared in a function: its home, as a named one's: "W4<unnamed-enum-A>@?1??one@@YAHXZ@".)
                    if (!put_local_home(m, c.a, c.d)) return false;
                    put(m, '@');
                    return true;
                }
                if (c.d == 0 && shared_namespace(p, d.scope)) put_own_mark(m);
                return put_scope(m, c.a, c.d);
            }
            if (own_name == 0 && c.kind == TypeKind::Record && (c.d == 0 || ((d.flags & kDeclLocal) && p->scopes.data[d.scope].kind != ScopeKind::Class))) {
                // A class with no name that a declaration after it is declared with.
                Str named = unnamed_type_name(s, c.a, c.d);
                if (named.len == 0) return false;
                const char* key = sema_class_keyword(s, c.a);
                put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
                put_name(m, named);
                if ((d.flags & kDeclLocal) && p->scopes.data[d.scope].kind != ScopeKind::Class) {
                    // (In a function: "?", which of its classes with no name it is, "?", and
                    // the function's whole name, as a named one's.)
                    if (!put_local_home(m, c.a, c.d)) return false;
                    put(m, '@');
                    return true;
                }
                if (shared_namespace(p, d.scope)) put_own_mark(m);
                return put_scope(m, c.a, 0);
            }
            if (own_name == 0 || own_name >= kNameSpecial) return false;
            if (d.flags & kDeclLocal) {
                // A class declared in a function: its name, "?", a number and "?", and the
                // function's whole name. The number is that of the scope it is declared in
                // (as a static local's is) where other object files may define the function
                // too; else which of the function's classes of that name it is, from 1. An
                // enum so too, after "W4".
                // (One with no name that a typedef names, "typedef struct { } B;", by that name.)
                if (c.kind == TypeKind::Enum) {
                    put(m, str_lit("W4"));
                } else {
                    const char* key = sema_class_keyword(s, c.a);
                    put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
                }
                put_name(m, ident_text(s, own_name));
                if (!put_local_home(m, c.a, c.d)) return false;
                put(m, '@');
                return true;
            }
            // A class template's specialization is named with its arguments; a class or an
            // enum inside one by its own name, with the specialization among its scopes.
            bool specialization = false;
            u32 around = 0;  // the instance its scopes are read in
            if (c.d != 0) {
                const Inst& in = s->insts.data[c.d];
                // (The class may be the partial specialization the instance was made from, or the
                // template's class as another declaration of the template declares it.)
                const Decl& td = p->decls.data[in.tmpl];
                bool own = c.kind == TypeKind::Record && in.tmpl != 0 && td.kind == DeclKind::ClassTemplate &&
                           (tag_key(s, td.target) == tag_key(s, c.a) || ((d.flags & kDeclSpecialization) && d.target == in.tmpl) ||
                            (d.name == td.name && d.scope == td.scope && !(d.flags & kDeclSpecialization)));
                if (own) {
                    specialization = true;
                    around = in.parent;
                } else {
                    around = c.d;
                }
            } else if (d.flags & (kDeclTemplated | kDeclSpecialization)) {
                return false;
            }
            if (c.kind == TypeKind::Enum) {
                put(m, str_lit("W4"));
            } else {
                // The key its definition is written with, if it has one.
                u32 def = 0;
                u32 env = 0;
                Why why = Why::None;
                const char* key = sema_class_keyword(s, class_pattern(s, c.a, 0, &def, &env, &why) ? def : c.a);
                put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
            }
            if (specialization) {
                if (!put_template_name(m, d.name, c.d, false)) return false;
            } else {
                put_name(m, ident_text(s, own_name));
            }
            return put_scope(m, c.a, around);
        }
        case TypeKind::Closure: {
            // A lambda's class: "<lambda_N>", inside the function its expression is written
            // in ("?0?" and the function's whole name). N counts the lambdas of that function
            // in the order they are written, from 1. (clang numbers those of a function that
            // is not inline through the whole file instead; such a name is this file's alone.)
            const u64* fn = s->lambda_functions.find(c.a);
            if (fn == nullptr || *fn == 0) return false;
            u32 function = static_cast<u32>(*fn & 0xFFFFFFFFu);
            const Decl& fd = p->decls.data[function];
            u32 in_decltype = 0;
            // (In the type of a member or a variable, "decltype([] { ... }) l;", or in a class's "using L = decltype([] { ... });".)
            const bool in_type = ((fd.kind == DeclKind::Typedef && p->scopes.data[fd.scope].kind == ScopeKind::Class) ||
                                  ((fd.kind == DeclKind::Field || fd.kind == DeclKind::Var) && p->nodes.data[c.a].tok < fd.tok)) &&
                                 decltype_lambda_ordinal(s, c.a, &in_decltype);
            if (const u64* argument = s->argument_lambdas.find(c.a); in_type || (argument != nullptr && *argument == kLambdaWrittenThere)) {
                // (Or a template argument, "B<[] { return 4; }>", or the default of a parameter: a name by where it is, this file's alone.)
                char text[40] = {};
                const u32 at = p->nodes.data[c.a].tok;
                const int len = c.d != 0 ? std::snprintf(text, sizeof(text), "<lambda_%u_arg_%u>", at, c.d) : std::snprintf(text, sizeof(text), "<lambda_%u_arg>", at);
                char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
                std::memcpy(kept, text, static_cast<u64>(len));
                put(m, 'V');
                put_name(m, Str{kept, static_cast<u64>(len)});
                put_own_mark(m);
                put(m, '@');
                return true;
            }
            if ((fd.kind == DeclKind::Function || fd.kind == DeclKind::Typedef) && decltype_lambda_ordinal(s, c.a, &in_decltype)) {
                // Written in "decltype(...)": "<lambda_N_>" in a function (N counted through the
                // file, as cl.exe does), "<lambda_N>" where a type is named at namespace scope.
                char text[32] = {};
                bool in_function = fd.kind == DeclKind::Function;
                // (An alias template's: told apart by its instance, "<lambda_N_I>", which only this object
                // file's names, internal.)
                bool of_alias_template = !in_function && (fd.flags & kDeclTemplated) != 0 && c.d != 0;
                int len = of_alias_template ? std::snprintf(text, sizeof(text), "<lambda_%u_%u>", in_decltype, c.d)
                                            : std::snprintf(text, sizeof(text), in_function ? "<lambda_%u_>" : "<lambda_%u>", in_decltype);
                char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
                std::memcpy(kept, text, static_cast<u64>(len));
                put(m, 'V');
                put_name(m, Str{kept, static_cast<u64>(len)});
                if (!in_function) {
                    if (!of_alias_template && shared_namespace(p, fd.scope)) put_own_mark(m);
                    put(m, '@');
                    return true;
                }
                // (A lambda in the function's own parameter type cannot be named by that
                // function, whose name writes the parameter type: it is named as at namespace
                // scope, "<lambda_N_>@@".)
                if (m->closure_home == function) {
                    put(m, '@');
                    return true;
                }
                put(m, str_lit("?1?"));
                u32 outer_home = m->closure_home;
                m->closure_home = function;
                bool ok = mangle_function_part(m, function, c.d);
                m->closure_home = outer_home;
                if (!ok) return false;
                put(m, '@');
                return true;
            }
            u32 outer = static_cast<u32>(*fn >> 32);
            if (outer == 0 && c.b == 0 && (fd.kind != DeclKind::Function || fd.init == 0 || p->nodes.data[c.a].tok < p->nodes.data[fd.init].tok)) {
                // (Typed by itself first, as a constant's part is: the one it is in is looked for.)
                u32 around[kMaxLambdaDepth] = {};
                const u32 count = lambdas_around(s, p->nodes.data[c.a].tok, around);
                if (count != 0 && p->nodes.data[around[count - 1]].tok > fd.tok) outer = around[count - 1];
            }
            bool in_argument = false;
            for (u32 around = outer, steps = 0; around != 0 && !in_argument && steps < kMaxLambdaDepth; ++steps) {
                in_argument = s->argument_lambdas.find(around) != nullptr;
                const u64* further = s->lambda_functions.find(around);
                around = further != nullptr ? static_cast<u32>(*further >> 32) : 0;
            }
            // (Or is in the initializer of a variable or a member, or in a default argument: "int q = [](auto v) { return [&] { struct S { ... }; ...
            // }(); }(1);", whose S is another for each call.)
            const bool in_body = fd.kind == DeclKind::Function && fd.init != 0 && lambda_in_body_around(s, fd.init, c.a) != 0;
            if (outer != 0 && (in_argument || !in_body) && c.b == 0) {
                // In one that is a template argument, "call<[](int x) { return [&] { ... }(); }>(1)": counted in the body of the one it is in.
                const Mangler before = *m;
                const u64 before_pos = m->out->pos;
                u32 number = 0;
                if (lambda_ordinal(p, p->nodes.data[outer].last, c.a, &number, 0, true)) {
                    put_lambda_name(m, 0, number, 0);
                    put_lambda_scope(m, p->nodes.data[outer].last, c.a);
                    if (put_lambda_call(m, outer, c.d)) {
                        put(m, '@');
                        return true;
                    }
                }
                *m = before;
                m->out->pos = before_pos;
            }
            if (fd.kind == DeclKind::Var && fd.init != 0) {
                // In a variable of a namespace's initializer: "<lambda_N>" counted in that
                // initializer, then the variable's name and where it is.
                u32 number = 0;
                if (!lambda_ordinal(p, fd.init, c.a, &number, 0) || fd.name == 0 || fd.name >= kNameSpecial) return false;
                put_lambda_name(m, 0, number, c.b);
                if (c.d != 0 && s->insts.data[c.d].tmpl != 0 && p->decls.data[s->insts.data[c.d].tmpl].kind == DeclKind::VarTemplate) {
                    // (A variable template's specialization: its name with its arguments.)
                    if (!put_template_name(m, fd.name, c.d, true)) return false;
                    return put_scope(m, function, s->insts.data[c.d].parent);
                }
                put_name(m, ident_text(s, fd.name));
                if (shared_namespace(p, fd.scope) && !declared_with(s, function, Kw::inline_)) put_own_mark(m);
                return put_scope(m, function, c.d);
            }
            if (fd.kind != DeclKind::Function && fd.kind != DeclKind::Field) return false;
            u32 number = 0;
            if (fd.kind == DeclKind::Function) {
                // In a default argument ("TFunctionRef<void(F&)> Handle = [](F&) {}"), typed in
                // the declaration that writes it. Of a class's member, clang's
                // "<lambda_P_N>": P counts the parameters from the last, N the lambdas in that
                // default from 1. Of another function, "<lambda_N>" with N counted through all
                // its defaults from 0 (clang counts those through the whole file; such a name
                // is this file's alone).
                u32 params = 0;
                for (u32 child = fd.first_child; child != 0; child = p->decls.data[child].next) params += p->decls.data[child].kind == DeclKind::Param;
                u32 index = 0;
                u32 before = 0;
                bool found = false;
                u32 in_param = 0;
                for (u32 child = fd.first_child; child != 0 && !found; child = p->decls.data[child].next) {
                    const Decl& pd = p->decls.data[child];
                    if (pd.kind != DeclKind::Param) continue;
                    in_param = 0;
                    if (pd.init != 0) found = lambda_ordinal(p, pd.init, c.a, &in_param, 0);
                    if (!found) {
                        before += in_param;
                        ++index;
                    }
                }
                if (found) {
                    bool member = p->scopes.data[fd.scope].kind == ScopeKind::Class || (fd.parent != 0 && p->decls.data[fd.parent].kind == DeclKind::FunctionTemplate && p->scopes.data[p->decls.data[fd.parent].scope].kind == ScopeKind::Class);
                    put_lambda_name(m, member ? params - index : 0, member ? in_param : before + in_param - 1, c.b);
                    put(m, str_lit("?1?"));
                    if (!mangle_function_part(m, function, c.d)) return false;
                    put(m, '@');
                    return true;
                }
            }
            const u32 around = fd.kind == DeclKind::Function && fd.init != 0 ? lambda_in_body_around(s, fd.init, c.a) : 0;
            if (around != 0 && c.b == 0) {
                // In another lambda's body: "<lambda_N>" counted in that body, from 1, and
                // "?0?" and that lambda's call operator, "??R<lambda_M>@?0??f@@YAHXZ@QEBA...Z".
                // (Inside a generic or mutable one, not written so: counted in the function, as
                // a name this file's alone.)
                Mangler before = *m;
                u64 before_pos = m->out->pos;
                if (!lambda_ordinal(p, p->nodes.data[around].last, c.a, &number, 0, true)) return false;
                put_lambda_name(m, 0, number, c.b);
                put_lambda_scope(m, p->nodes.data[around].last, c.a);
                if (put_lambda_call(m, around, c.d)) {
                    put(m, '@');
                    return true;
                }
                *m = before;
                m->out->pos = before_pos;
                number = 0;
            }
            if (fd.kind == DeclKind::Field || fd.init == 0 || !lambda_ordinal(p, fd.init, c.a, &number, 0, around == 0)) {
                // In a member's default initializer, "TFunction<void()> F = [] {};", typed for a
                // constructor that uses it: "<lambda_N>" counted in that initializer, then the
                // member's name and its class. (Of a class that is not a template's.)
                u32 owner = p->scopes.data[fd.scope].owner;
                if (fd.kind == DeclKind::Field) owner = p->scopes.data[fd.scope].kind == ScopeKind::Class ? owner : 0;
                if (owner != 0 && p->decls.data[owner].kind == DeclKind::Class && ((p->decls.data[owner].flags & kDeclTemplated) || decl_is_dependent(s, owner)) &&
                    !(p->decls.data[owner].flags & kDeclSpecialization) && c.d != 0) {
                    // (Of a class template's, or of a class inside one, TMeshAABBTree3<M>'s
                    // FTreeTraversal: "<lambda_N>" counted through the initializers of all its
                    // members, then the class in its instance, as clang names it.)
                    number = 0;
                    bool found = false;
                    for (u32 child = p->decls.data[owner].first_child; child != 0 && !found; child = p->decls.data[child].next) {
                        const Decl& cd = p->decls.data[child];
                        if (cd.kind == DeclKind::Field && cd.init != 0) found = lambda_ordinal(p, cd.init, c.a, &number, 0);
                    }
                    if (!found) return false;
                    put_lambda_name(m, 0, number, c.b);
                    return put_scopes(m, p->decls.data[owner].own_scope, c.d, 0);
                }
                if (owner == 0 || p->decls.data[owner].kind != DeclKind::Class || (p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization)) || c.d != 0) return false;
                u32 field = 0;
                for (u32 child = p->decls.data[owner].first_child; child != 0 && field == 0; child = p->decls.data[child].next) {
                    const Decl& cd = p->decls.data[child];
                    number = 0;
                    if (cd.kind == DeclKind::Field && cd.init != 0 && cd.name != 0 && cd.name < kNameSpecial && lambda_ordinal(p, cd.init, c.a, &number, 0)) field = child;
                }
                if (field == 0) return false;
                put_lambda_name(m, 0, number, c.b);
                put_name(m, ident_text(s, p->decls.data[field].name));
                return put_scope(m, field, 0);
            }
            // (Inside a lambda with "auto" parameters, a class for each call of that one: told
            // apart by the types it was typed with, the same in every file.)
            put_lambda_name(m, 0, number, c.b);
            put_lambda_scope(m, fd.init, c.a);
            if (!mangle_function_part(m, function, c.d)) return false;
            put(m, '@');
            return true;
        }
        case TypeKind::Vector: {
            // A vector is named as the union or struct the Microsoft headers have for it:
            // "__m128" for four floats, "__m128d" for two doubles, "__m128i" for two long
            // longs, and so for 256 and 512 bits; "__m64" for one long long. Any other is
            // "__vector<element, count>" in the namespace "__clang".
            const Type ec = canonical_type(s, c.a);
            if (ec.kind != TypeKind::Builtin || builtin_size(ec.builtin) == 0) return false;
            u32 bits = c.b * 8;
            u32 count = c.b / builtin_size(ec.builtin);
            const char* named = nullptr;
            bool is_struct = false;
            if (bits == 64 && ec.builtin == Builtin::LongLong) named = "__m64";
            if (ec.builtin == Builtin::Float) named = bits == 128 ? "__m128" : bits == 256 ? "__m256" : bits == 512 ? "__m512" : nullptr;
            if (ec.builtin == Builtin::LongLong && bits >= 128) named = bits == 128 ? "__m128i" : bits == 256 ? "__m256i" : bits == 512 ? "__m512i" : nullptr;
            if (ec.builtin == Builtin::Double) {
                named = bits == 128 ? "__m128d" : bits == 256 ? "__m256d" : bits == 512 ? "__m512d" : nullptr;
                is_struct = named != nullptr;
            }
            put(m, is_struct ? 'U' : 'T');
            if (named != nullptr) {
                put_name(m, str_from_cstr(named));
                put(m, '@');
                return true;
            }
            const char* element = builtin_code(ec.builtin);
            if (element == nullptr) return false;
            u64 start = m->out->pos;
            put(m, str_lit("?$__vector@"));
            put(m, str_from_cstr(element));
            put(m, str_lit("$0"));
            put_number(m, count);
            put(m, '@');
            Str whole = Str{reinterpret_cast<const char*>(m->out->base) + start, m->out->pos - start};
            bool again = false;
            for (u32 i = 0; i < m->name_count && !again; ++i) {
                if (!str_eq(m->names[i], whole)) continue;
                m->out->pos = start;
                put(m, static_cast<char>('0' + i));
                again = true;
            }
            if (!again && m->name_count < 10) {
                m->name_insts[m->name_count] = 0;
                m->names[m->name_count++] = whole;
            }
            put_name(m, str_lit("__clang"));
            put(m, '@');
            return true;
        }
        case TypeKind::Complex: {
            // "_Complex int" is named as the struct "__clang::_Complex<int>", as clang has it.
            const Type ec = canonical_type(s, c.a);
            const char* element = ec.kind == TypeKind::Builtin ? builtin_code(ec.builtin) : nullptr;
            if (element == nullptr) return false;
            put(m, 'U');
            u64 start = m->out->pos;
            put(m, str_lit("?$_Complex@"));
            put(m, str_from_cstr(element));
            put(m, '@');
            Str whole = Str{reinterpret_cast<const char*>(m->out->base) + start, m->out->pos - start};
            bool again = false;
            for (u32 i = 0; i < m->name_count && !again; ++i) {
                if (!str_eq(m->names[i], whole)) continue;
                m->out->pos = start;
                put(m, static_cast<char>('0' + i));
                again = true;
            }
            if (!again && m->name_count < 10) {
                m->name_insts[m->name_count] = 0;
                m->names[m->name_count++] = whole;
            }
            put_name(m, str_lit("__clang"));
            put(m, '@');
            return true;
        }
        default: return false;
    }
}

// The declaration of member function `fn` inside its class: itself, or for a definition
// written outside the class, the declaration there with the same type.
u32 in_class_declaration(Sema* s, u32 fn, u32 cls, u32 inst) {
    const Parser* p = s->p;
    // (A member specialized for an instance of a partial specialization is filed with the template's own: it is the
    // one the partial specialization declares.)
    u32 scope = p->decls.data[fn].scope;
    if (inst != 0) {
        const u32 pattern = s->insts.data[inst].pattern;
        const u32 tmpl = s->insts.data[inst].tmpl;
        if (pattern != 0 && pattern != cls && tmpl != 0 && p->decls.data[tmpl].target == cls && (p->decls.data[pattern].flags & kDeclSpecialization) && p->decls.data[pattern].own_scope != 0) {
            cls = pattern;
            scope = p->decls.data[pattern].own_scope;
        }
    }
    if (p->decls.data[fn].parent == cls) return fn;
    // (A member template's function is declared as the template: only a template is its
    // declaration, not a function of the same type beside it, "I& Load(int)" and
    // "template <class T> static T& Load(int)".)
    u32 fn_parent = p->decls.data[fn].parent;
    bool fn_templated = fn_parent != 0 && p->decls.data[fn_parent].kind == DeclKind::FunctionTemplate;
    // (An explicit specialization, "template <> float G::Abs(float)", is declared as the template too.)
    bool specialization = (p->decls.data[fn].flags & kDeclSpecialization) != 0;
    if (fn_templated && p->decls.data[fn_parent].parent == cls) return fn;
    QualType type = decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const u32* latest = p->names.find((u64{scope} << 32) | p->decls.data[fn].name);
    for (u32 named = latest != nullptr ? *latest : 0; named != 0; named = p->decls.data[named].prev_named) {
        // (A member template is declared there as the template: its function is the declaration.)
        const Decl& nd = p->decls.data[named];
        u32 x = nd.kind == DeclKind::FunctionTemplate && nd.parent == cls && nd.target != 0 ? nd.target : named;
        const Decl& d = p->decls.data[x];
        if (x == fn || d.kind != DeclKind::Function || (d.parent != cls && x == named)) continue;
        if (!specialization && (nd.kind == DeclKind::FunctionTemplate) != fn_templated) continue;
        QualType other = decl_type(s, x, inst);
        if (other == 0 || is_unresolved(s, other) || type_without_noexcept(s, other) != type_without_noexcept(s, type)) continue;
        // Conversion functions differ in what they convert to, which their types do not say.
        if (d.name == kNameConversion) {
            QualType a = conversion_target(s, fn, inst);
            QualType b = conversion_target(s, x, inst);
            if (a == 0 || b == 0 || canonical(s, a) != canonical(s, b)) continue;
        }
        return x;
    }
    return 0;
}

// The first declaration of function `fn` in its scope: the one with the same type declared
// earliest. A function's name is its first declaration's: the parameters as written there, and
// whether it is static.
// A definition need not say "__vectorcall" again, "H S::m(H h) {...}": `ft` with what the
// declaration `first` says.
static Type with_convention_of(Sema* s, Type ft, u32 first, u32 inst) {
    QualType type = decl_type(s, first, inst);
    if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Function) ft.flags |= canonical_type(s, type).flags & kTypeVectorcall;
    return ft;
}

u32 first_declaration(Sema* s, u32 fn) {
    const Parser* p = s->p;
    QualType type = decl_type(s, fn, 0);
    if (type == 0 || is_unresolved(s, type)) return fn;
    u32 first = fn;
    const u32* latest = p->names.find((u64{p->decls.data[fn].scope} << 32) | p->decls.data[fn].name);
    for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (x >= first || d.kind != DeclKind::Function || d.scope != p->decls.data[fn].scope) continue;
        if (d.flags & (kDeclTemplated | kDeclSpecialization)) continue;
        QualType other = decl_type(s, x, 0);
        if (other != 0 && !is_unresolved(s, other) && type_without_noexcept(s, other) == type_without_noexcept(s, type)) first = x;
    }
    return first;
}

// For the function `fn` of a function template that has its body, read in `inst`: the function
// of the template's first declaration that this defines, whose parameters the name is written
// with ("template <class It> void F(It, It);" and its definition "template <class It> void F(It
// f, const It l) {...}" are one function, named "U?$A@H@@0" as the first is written). `fn` if
// none is declared before it.
static u32 first_template_declaration(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body) return fn;
    const Decl& td = p->decls.data[d.parent];
    u32 first = fn;
    const u32* latest = p->names.find((u64{td.scope} << 32) | td.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (x >= d.parent || xd.kind != DeclKind::FunctionTemplate || xd.scope != td.scope || xd.target == 0) continue;
        if (definition_of(s, xd.target, inst) == fn) first = xd.target;
    }
    return first;
}

// An operator function's code, after "?": "?8" is operator==.
const char* operator_code(u32 name) {
    if (name == kNameConstructor) return "0";
    if (name == kNameDestructor) return "1";
    if (name == kNameOperatorNew) return "2";
    if (name == kNameOperatorDelete) return "3";
    if (name == kNameOperatorNewArray) return "_U";
    if (name == kNameOperatorDeleteArray) return "_V";
    if (name == kNameOperatorCoAwait) return "__L";
    if (name == kNameOperatorCall) return "R";
    if (name == kNameOperatorSubscript) return "A";
    if (name == kNameConversion) return "B";  // the type it converts to is its return type
    if (name < kNameOperatorTok) return nullptr;
    switch (static_cast<Tok>(name - kNameOperatorTok)) {
        case Tok::Equal: return "4";
        case Tok::GreaterGreater: return "5";
        case Tok::LessLess: return "6";
        case Tok::Exclaim: return "7";
        case Tok::EqualEqual: return "8";
        case Tok::ExclaimEqual: return "9";
        case Tok::Arrow: return "C";
        case Tok::Star: return "D";
        case Tok::PlusPlus: return "E";
        case Tok::MinusMinus: return "F";
        case Tok::Minus: return "G";
        case Tok::Plus: return "H";
        case Tok::Amp: return "I";
        case Tok::ArrowStar: return "J";
        case Tok::Slash: return "K";
        case Tok::Percent: return "L";
        case Tok::Less: return "M";
        case Tok::LessEqual: return "N";
        case Tok::Greater: return "O";
        case Tok::GreaterEqual: return "P";
        case Tok::Comma: return "Q";
        case Tok::Tilde: return "S";
        case Tok::Caret: return "T";
        case Tok::Pipe: return "U";
        case Tok::AmpAmp: return "V";
        case Tok::PipePipe: return "W";
        case Tok::StarEqual: return "X";
        case Tok::PlusEqual: return "Y";
        case Tok::MinusEqual: return "Z";
        case Tok::SlashEqual: return "_0";
        case Tok::PercentEqual: return "_1";
        case Tok::GreaterGreaterEqual: return "_2";
        case Tok::LessLessEqual: return "_3";
        case Tok::AmpEqual: return "_4";
        case Tok::PipeEqual: return "_5";
        case Tok::CaretEqual: return "_6";
        case Tok::Spaceship: return "__M";
        default: return nullptr;
    }
}

// A variable that is an array of elements with qualifiers `quals`, as a pointer to its element
// would be: "PA", to a const one "QB", a volatile one "RC", a const volatile one "SD".
void put_array_pointer(Mangler* m, u32 quals) {
    u32 cv = (quals & kQualConst ? 1u : 0u) | (quals & kQualVolatile ? 2u : 0u);
    put(m, "PQRS"[cv]);
    put(m, "ABCD"[cv]);
}

// The type of a variable that is an array of arrays, `q`: "PA" (of const elements "QA", volatile "RA", both "SA"), "Y",
// how many bounds follow the first and each of them, the element with its qualifiers, and "A".
bool put_array_of_arrays(Mangler* m, QualType type) {
    Sema* s = m->s;
    const QualType q = canonical(s, type);
    u64 bounds[8] = {};
    u32 count = 0;
    u32 quals = qt_quals(q);
    QualType element = canonical(s, type_of(s, q).a);
    for (;;) {
        const Type ec = type_of(s, element);
        quals |= qt_quals(element);
        if (ec.kind != TypeKind::Array) break;
        if (count == 8 || (ec.flags & kTypeIncomplete)) return false;
        bounds[count++] = ec.b;
        element = canonical(s, ec.a);
    }
    if (type_of(s, element).kind == TypeKind::Function) return false;
    put(m, "PQRS"[(quals & kQualConst ? 1u : 0u) | (quals & kQualVolatile ? 2u : 0u)]);
    put(m, str_lit("AY"));
    put_number(m, count);
    for (u32 i = 0; i < count; ++i) put_number(m, static_cast<i64>(bounds[i]));
    if (!put_array_element(m, written_element(s, type, element), quals)) return false;
    put(m, 'A');
    return true;
}

// The name of function `fn` of instance `inst` as part of another name: of a class or a lambda in
// it, or of an instance it is a template argument of.
bool mangle_function_part(Mangler* m, u32 fn, u32 inst) {
    u32 outer = m->inst;
    u32 outer_part = m->part_home;
    m->inst = inst;
    m->part_home = fn;
    bool ok = mangle_function(m, fn);
    m->inst = outer;
    m->part_home = outer_part;
    return ok;
}

bool mangle_function(Mangler* m, u32 fn) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    QualType type = decl_type(s, fn, m->inst);
    // (A function declared in a function template's body whose type names no parameter: as written.)
    if ((type == 0 || is_unresolved(s, type)) && m->inst == 0 && (d.flags & kDeclLocal)) type = decl_type_written(s, fn);
    if (type == 0 || is_unresolved(s, type)) return false;
    Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function) return false;
    {
        // (The type as written, so that its result keeps a function's parameters' qualifiers;
        // see written_function.)
        const Type written = type_of(s, written_sugar_off(s, type));
        if (written.kind == TypeKind::Function && written.c == ft.c && written.flags == ft.flags && canonical(s, written.a) == canonical(s, ft.a)) ft = written;
    }
    if (d.name == kNameConversion) {
        // What it returns is what it converts to.
        QualType target = conversion_target(s, fn, m->inst);
        // (One whose result is deduced, "operator auto()", and is no template's is named without it.)
        const bool deduced = d.parent == 0 || p->decls.data[d.parent].kind != DeclKind::FunctionTemplate ? written_result(s, fn).placeholder != 0 : false;
        if (!deduced && (target == 0 || is_unresolved(s, target))) return false;
        if (target != 0 && !is_unresolved(s, target)) ft.a = target;
    }
    // A function template's specialization: `fn` is the template's function, read in the
    // instance that holds its arguments. What it is inside is what the template is inside,
    // read in the instance around that one.
    u32 tmpl = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate ? d.parent : 0;
    u32 around = m->inst;
    if (tmpl != 0) {
        const Inst& own = s->insts.data[m->inst];
        if (m->inst == 0 || own.tmpl == 0 || template_key(s, own.tmpl) != template_key(s, tmpl)) return false;
        around = own.parent;
    }
    u32 placed = tmpl != 0 ? tmpl : fn;  // the declaration whose scope is the function's
    u32 placed_scope = p->decls.data[placed].scope;
    if ((d.flags | p->decls.data[placed].flags) & kDeclFriend) {
        // A friend declared in a class is a member of the namespace around the class. Not one
        // of a class template: each specialization of that declares its own. (One named with
        // its class, "friend A::A(const B&);", is that class's member.)
        u32 writer = p->decls.data[placed].parent;
        bool named_with_class = writer != 0 && p->decls.data[writer].own_scope != placed_scope && p->decls.data[writer].kind == DeclKind::Class;
        while (!named_with_class && p->scopes.data[placed_scope].kind == ScopeKind::Class) {
            u32 owner = p->scopes.data[placed_scope].owner;
            if (owner == 0 || (p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization))) return false;
            placed_scope = p->scopes.data[placed_scope].parent;
        }
    }
    if (tmpl == 0 && (d.flags & kDeclLocal)) {
        // A function declared in a block is a member of the namespace around it (outside the
        // class too, in a member function's body, defined inside the class or outside it).
        u32 steps = 0;
        while (placed_scope != 0 && steps++ < 256 &&
               (p->scopes.data[placed_scope].kind == ScopeKind::Block || p->scopes.data[placed_scope].kind == ScopeKind::Function ||
                p->scopes.data[placed_scope].kind == ScopeKind::Class || p->scopes.data[placed_scope].kind == ScopeKind::Redirect ||
                p->scopes.data[placed_scope].kind == ScopeKind::TemplateParams)) {
            placed_scope = p->scopes.data[placed_scope].parent;
        }
        if (placed_scope == 0 || p->scopes.data[placed_scope].kind != ScopeKind::Namespace) return false;
    }
    if (tmpl != 0 && p->scopes.data[placed_scope].kind == ScopeKind::Namespace && p->scopes.data[placed_scope].owner != 0 &&
        (p->decls.data[p->scopes.data[placed_scope].owner].flags & kDeclInline)) {
        // (An instance of a template of an inline namespace that is specialized in the namespace around it, "template <> int f<int>(int)":
        // clang names it as that one's.)
        const u32 made = definition_of(s, fn, m->inst);
        if (made != 0 && (p->decls.data[made].flags & kDeclSpecialization)) placed_scope = p->decls.data[made].scope;
    }
    const Scope& scope = p->scopes.data[placed_scope];
    bool is_member = scope.kind == ScopeKind::Class;
    put(m, '?');
    if (tmpl != 0) {
        if (d.name == kNameLiteralOperator) {
            if (d.tok == 0 || d.tok + 2 >= p->toks.count || p->toks.data[d.tok + 1].kind != Tok::StringLiteral) return false;
            Str spelling = pp_spelling(p->pp, &s->arena, p->toks.data[d.tok + 1]);
            m->literal_suffix = spelling.len > 2 ? Str{spelling.data + 2, spelling.len - 2} : p->toks.data[d.tok + 2].kind == Tok::Identifier ? ident_text(s, p->toks.data[d.tok + 2].ident) : Str{};
        }
        if (!put_template_name(m, d.name, m->inst, true)) return false;
    } else if (d.name != 0 && d.name < kNameSpecial) {
        put_name(m, ident_text(s, d.name));
    } else if (d.name == kNameLiteralOperator) {
        // operator""_x is "?__K_x@": the suffix is part of the string's token, or the name
        // after it.
        if (d.tok == 0 || d.tok + 2 >= p->toks.count || p->toks.data[d.tok + 1].kind != Tok::StringLiteral) return false;
        Temp temp = temp_begin(&s->scratch);
        Str spelling = pp_spelling(p->pp, &s->scratch, p->toks.data[d.tok + 1]);
        Str suffix = {};
        if (spelling.len > 2) {
            suffix = Str{spelling.data + 2, spelling.len - 2};
        } else if (p->toks.data[d.tok + 2].kind == Tok::Identifier) {
            suffix = ident_text(s, p->toks.data[d.tok + 2].ident);
        }
        if (suffix.len != 0) {
            put(m, str_lit("?__K"));
            put_name(m, suffix);
        }
        temp_end(temp);
        if (suffix.len == 0) return false;
    } else {
        const char* code = operator_code(d.name);
        if (code == nullptr) return false;
        put(m, '?');
        put(m, str_from_cstr(code));
    }
    if (m->part_home == fn && shared_namespace(p, placed_scope) && (tmpl != 0 ? sema_static_template(s, fn, m->inst) : declared_with(s, fn, Kw::static_))) put_own_mark(m);
    if (!put_scopes(m, placed_scope, around, is_member || !(p->scopes.data[placed_scope].reserved & kScopeOpenedAround) ? fn : tmpl != 0 ? first_template_declaration(s, fn, m->inst) : first_declaration(s, fn))) return false;
    bool special = d.name == kNameConstructor || d.name == kNameDestructor;
    if (!is_member) {
        put(m, 'Y');
        u32 first = tmpl != 0 ? first_template_declaration(s, fn, m->inst) : first_declaration(s, fn);
        return put_function(m, with_convention_of(s, ft, first, m->inst), false, first, tmpl != 0);
    }
    // A member: by its access, and whether it is static or virtual.
    u32 declared = 0;
    if (tmpl == 0) {
        declared = in_class_declaration(s, fn, scope.owner, m->inst);
    } else if (p->decls.data[tmpl].parent == scope.owner) {
        declared = fn;
    } else {
        // A member template defined outside its class: the template's declaration in the class.
        // (Of several of that name, "f(T)" and "static f(T, int)", the one whose type it has.)
        u32 key = template_key(s, tmpl);
        QualType own = decl_type(s, fn, m->inst);
        bool typed = own != 0 && !is_unresolved(s, own);
        bool exact = false;
        for (u32 x = p->decls.data[scope.owner].first_child; x != 0 && !exact; x = p->decls.data[x].next) {
            const Decl& xd = p->decls.data[x];
            if (xd.kind != DeclKind::FunctionTemplate || xd.name != d.name || xd.target == 0 || template_key(s, x) != key) continue;
            QualType theirs = typed ? decl_type(s, xd.target, m->inst) : 0;
            exact = typed && theirs != 0 && !is_unresolved(s, theirs) && canonical(s, theirs) == canonical(s, own);
            if (declared != 0 && !exact) continue;
            declared = xd.target;
            placed = x;
        }
    }
    if (declared == 0) return false;
    const DeclSyntax* sx = syntax_or_null(s, declared);
    u32 extra = sx != nullptr ? sx->extra : 0;
    // The access the class gives it; a definition outside the class has none of its own, or
    // one that is not the class's ("protected" in the class, defined after a "public:" there).
    u8 access = p->decls.data[declared].reserved & kDeclAccessMask;
    if (access == 0) access = p->decls.data[placed].reserved & kDeclAccessMask;
    if (access == 0) return false;
    char code = access == kDeclPrivate ? 'A' : access == kDeclProtected ? 'I' : 'Q';
    bool is_static = (extra & kSyntaxStatic) != 0 || d.name == kNameOperatorNew || d.name == kNameOperatorDelete ||
                     d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray;
    // Virtual if it says so, or if it overrides a virtual function of a base without saying.
    bool is_virtual = (extra & (kSyntaxVirtual | kSyntaxOverride | kSyntaxFinal)) != 0;
    if (!is_virtual && !is_static && tmpl == 0 && d.name != kNameConstructor) {
        bool unknown = false;
        is_virtual = (function_facts(s, declared, around, &unknown) & kFactVirtual) != 0;
        if (!is_virtual && unknown) return false;
    }
    if (is_static) code = static_cast<char>(code + 2);
    if (is_virtual) code = static_cast<char>(code + 4);
    if (m->thunk_sig != 0) {
        // A thunk: its adjustment, then the type of the function whose slot it is in.
        QualType sig = decl_type(s, m->thunk_sig, m->thunk_sig_inst);
        if (sig == 0 || is_unresolved(s, sig) || is_static) return false;
        const Type st = canonical_type(s, sig);
        if (st.kind != TypeKind::Function) return false;
        put(m, m->thunk_access);
        put(m, 'E');
        if (st.flags & kTypeRefLValue) put(m, 'G');
        if (st.flags & kTypeRefRValue) put(m, 'H');
        put(m, qualifier_code(((st.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((st.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u)));
        return put_function(m, st, false, 0, false);
    }
    put(m, code);
    if (!is_static) {
        put(m, 'E');
        // ("f() &" and "f() &&": G and H, before the qualifiers.)
        if (ft.flags & kTypeRefLValue) put(m, 'G');
        if (ft.flags & kTypeRefRValue) put(m, 'H');
        put(m, qualifier_code(((ft.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((ft.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u)));
    }
    return put_function(m, with_convention_of(s, ft, declared, m->inst), special, declared, tmpl != 0);
}

}  // namespace

// Whether `tok` .. `end` hold "__declspec(<word>)".
// `attribute_only`: the GNU spelling alone, as after a declarator, where no __declspec of the
// declaration's is written.
// (`of_object`: the specifiers are a variable's or a function's, which has nothing of what a class named among them says,
// "class __declspec(dllimport) Bar* q;".)
static bool declspec_in(Sema* s, u32 tok, u32 end, Str word, bool attribute_only = false, bool of_object = false) {
    bool braced = false;
    for (; tok + 1 < end; ++tok) {
        const Kw key = of_object && !braced ? kw_at(s, tok) : Kw::none;
        if (key == Kw::class_ || key == Kw::struct_ || key == Kw::union_ || key == Kw::enum_) {
            while (tok + 2 < end && (kw_at(s, tok + 1) == Kw::declspec || kw_at(s, tok + 1) == Kw::attribute) && tok_is(s, tok + 2, Tok::LParen)) tok = skip_group(s, tok + 2, end) - 1;
            continue;
        }
        // (GNU's "__attribute__((dllexport))" and "((selectany))" say the same. Not one inside
        // braces, a member's or a body's; and after a declarator nothing is looked for past them.)
        braced = braced || tok_is(s, tok, Tok::LBrace);
        if (attribute_only && braced) break;
        if (!braced && kw_at(s, tok) == Kw::attribute && tok_is(s, tok + 1, Tok::LParen) && (str_eq(word, str_lit("dllexport")) || str_eq(word, str_lit("dllimport")) || str_eq(word, str_lit("selectany")))) {
            u32 depth = 0;
            for (u32 at = tok + 1; at < end; ++at) {
                if (tok_is(s, at, Tok::LParen)) ++depth;
                else if (tok_is(s, at, Tok::RParen) && --depth == 0) break;
                const PpToken& t = tok_at(s, at);
                if (depth == 2 && t.kind == Tok::Identifier && str_eq(ident_text(s, t.ident), word)) return true;
            }
        }
        if (attribute_only || kw_at(s, tok) != Kw::declspec || !tok_is(s, tok + 1, Tok::LParen)) continue;
        for (u32 at = tok + 2; at < end && !tok_is(s, at, Tok::RParen); ++at) {
            const PpToken& t = tok_at(s, at);
            if (t.kind == Tok::Identifier && str_eq(ident_text(s, t.ident), word)) return true;
        }
    }
    return false;
}

bool sema_exported_base(Sema* s, u32 inst) {
    const Parser* p = s->p;
    if (inst == 0) return false;
    if (!s->exported_bases_built) {
        s->exported_bases_built = true;
        for (u32 x : noted_decls(s)) {
            const Decl& d = p->decls.data[x];
            if (d.kind != DeclKind::Class || d.own_scope == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal)) || decl_is_dependent(s, x)) continue;
            if (!sema_declspec(s, x, str_lit("dllexport"))) continue;
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, tag_key(s, x), 0, &why);
            if (layout == nullptr) continue;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace base = s->bases.data[layout->first_base + i];
                if (base.inst != 0) s->exported_bases.push(Entity{base.decl, base.inst});
            }
        }
        // (And their own bases that are instances, and theirs: the instance an exported class
        // derives from is exported, so what it derives from is too, as clang-cl has it,
        // "TInteractiveToolCommands<T>" and its "TCommands<T>".)
        for (u32 at = 0; at < s->exported_bases.count && at < 4096; ++at) {
            const Entity e = s->exported_bases.data[at];
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, e.decl, e.inst, &why);
            if (layout == nullptr) continue;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace base = s->bases.data[layout->first_base + i];
                if (base.inst == 0) continue;
                bool seen = false;
                for (u32 j = 0; j < s->exported_bases.count && !seen; ++j) seen = s->exported_bases.data[j].inst == base.inst;
                if (!seen) s->exported_bases.push(Entity{base.decl, base.inst});
            }
        }
    }
    for (u32 i = 0; i < s->exported_bases.count; ++i) {
        if (s->exported_bases.data[i].inst == inst) return true;
    }
    return false;
}

// Whether explicit specializations `a` and `b`, one naming its arguments and one leaving them to
// be deduced, are of the same instance: "template<> bool SLATEIM_API SpinBox(float&, const
// FSpinBoxParams<float>&);" and "template<> bool SpinBox<float>(float&, const
// FSpinBoxParams<float>&) {...}".
static bool same_specialization(Sema* s, u32 a, u32 b) {
    if (tok_is(s, s->p->decls.data[a].tok + 1, Tok::Less) == tok_is(s, s->p->decls.data[b].tok + 1, Tok::Less)) return false;
    u32 a_inst = 0;
    u32 b_inst = 0;
    u32 a_fn = specialized_template(s, a, &a_inst);
    if (a_fn == 0 || a_inst == 0 || specialized_template(s, b, &b_inst) != a_fn || b_inst == 0) return false;
    if (b_inst == a_inst) return true;
    // (Or the same arguments, one named through a typedef: "SpinBox<int32>(...)" beside the
    // declaration deduced "SpinBox(int32&, ...)", int32 being FPlatformTypes::int32.)
    const Inst& ai = s->insts.data[a_inst];
    const Inst& bi = s->insts.data[b_inst];
    if (ai.arg_count != bi.arg_count) return false;
    for (u32 i = 0; i < ai.arg_count; ++i) {
        const TArg& x = s->targs.data[ai.first_arg + i];
        const TArg& y = s->targs.data[bi.first_arg + i];
        if (x.kind != y.kind) return false;
        if (x.kind == ArgKind::Type) {
            if (x.type == 0 || y.type == 0 || is_unresolved(s, x.type) || is_unresolved(s, y.type) || canonical(s, x.type) != canonical(s, y.type)) return false;
        } else if (x.kind != ArgKind::Value || x.value != y.value) {
            return false;
        }
    }
    return true;
}

// Whether the names at tokens `a` and `b` are followed by the same template arguments, as
// written, or both by none.
static bool same_written_args(Sema* s, u32 a, u32 b) {
    bool a_args = a != 0 && tok_is(s, a + 1, Tok::Less);
    bool b_args = b != 0 && tok_is(s, b + 1, Tok::Less);
    if (a_args != b_args) return false;
    if (!a_args) return true;
    u32 a_end = skip_template_args(s, a + 1);
    u32 b_end = skip_template_args(s, b + 1);
    if (a_end == 0 || b_end == 0 || a_end - a != b_end - b) return false;
    for (u32 i = 1; a + i < a_end; ++i) {
        const PpToken& x = tok_at(s, a + i);
        const PpToken& y = tok_at(s, b + i);
        if (x.kind != y.kind || x.ident != y.ident) return false;
        if (x.kind == Tok::Number && s->p->pp != nullptr) {
            Temp temp = temp_begin(&s->scratch);
            bool same = str_eq(pp_spelling(s->p->pp, &s->scratch, x), pp_spelling(s->p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
    }
    return true;
}

bool sema_static_template(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    u32 tmpl = inst != 0 ? s->insts.data[inst].tmpl : 0;
    if (tmpl == 0) return false;
    const Decl& td = p->decls.data[tmpl];
    if ((td.kind != DeclKind::FunctionTemplate && td.kind != DeclKind::VarTemplate) || p->scopes.data[td.scope].kind != ScopeKind::Namespace) return false;
    // (Asked at every mention of an instance: whether any template of the name is static is kept.)
    bool added = false;
    u32* kept = s->static_templates.find_or_add(template_key(s, tmpl), 0, &added);
    if (!added && *kept == 2) return false;
    const u32* latest = p->names.find((u64{td.scope} << 32) | td.name);
    QualType type = decl_type(s, decl, (p->decls.data[decl].flags & kDeclSpecialization) ? 0 : inst);
    bool any = false;
    bool found = false;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && !found; x = p->decls.data[x].prev_named) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != td.kind || xd.scope != td.scope || xd.target == 0 || !has_specifier(s, xd.target, Kw::static_)) continue;
        any = true;
        found = td.kind == DeclKind::VarTemplate || x == tmpl || xd.target == decl;
        if (found || type == 0 || is_unresolved(s, type)) continue;
        // (Another declaration of the template, of the same type in this instance.)
        QualType theirs = decl_type(s, xd.target, inst);
        found = theirs != 0 && !is_unresolved(s, theirs) && type_without_noexcept(s, theirs) == type_without_noexcept(s, type);
    }
    if (!any) s->static_templates.put(template_key(s, tmpl), 2);
    return found;
}

u32 sema_redeclarations(Sema* s, u32 decl, u32* out, u32 cap) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    u32 count = 0;
    if (cap == 0) return 0;
    out[count++] = decl;
    if (s->declared_once.data[decl] != 0) return count;
    bool is_function = d.kind == DeclKind::Function;
    QualType type = is_function ? decl_type(s, decl, 0) : 0;
    if (is_function && (type == 0 || is_unresolved(s, type))) return count;
    // (A function template's explicit specialization is declared again by those of the same
    // instance: "template <> X f<A>();", then its definition. They have its type and name the
    // same arguments, if they name them.)
    bool is_spec = is_function && (d.flags & kDeclSpecialization) != 0;
    if (is_spec) {
        special_definitions(s);
        const u32* head = s->special_defs.find((u64{d.scope} << 32) | d.name);
        for (u32 at = head != nullptr ? *head : 0; at != 0 && count < cap; at = s->special_list.data[at - 1].inst) {
            u32 x = s->special_list.data[at - 1].decl;
            if (x == decl) continue;
            QualType other = decl_type(s, x, 0);
            if (other == 0 || is_unresolved(s, other) || type_without_noexcept(s, other) != type_without_noexcept(s, type)) continue;
            if (same_written_args(s, d.tok, p->decls.data[x].tok) || same_specialization(s, decl, x)) out[count++] = x;
        }
        return count;
    }
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    if (is_function) {
        // (A function: the functions of its name in its scope are listed once, with their types,
        // so that a name with hundreds of overloads there, "operator==", is not read again for
        // each one asked about. The same ones, in the same order, as the walk below.)
        u64 key = (u64{d.scope} << 32) | d.name;
        bool added = false;
        u32* at = s->overload_index.find_or_add(key, 0, &added);
        if (added) {
            u32 start = s->overload_list.count;
            s->overload_list.push(0);
            u32 listed = 0;
            u32 steps = 0;
            for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
                const Decl& o = p->decls.data[x];
                if (o.kind != DeclKind::Function || o.scope != d.scope || (o.flags & (kDeclTemplated | kDeclSpecialization))) continue;
                QualType other = x == decl ? type : decl_type(s, x, 0);
                s->overload_list.push(x);
                s->overload_list.push(other == 0 || is_unresolved(s, other) ? 0 : canonical(s, other));
                s->overload_list.push(0);  // (without noexcept: filled when first asked)
                ++listed;
            }
            s->overload_list.data[start] = listed;
            at = s->overload_index.find(key);  // (the table may have grown)
            *at = start + 1;
        }
        QualType want = canonical(s, type);
        u32 start = *at - 1;
        u32 listed = s->overload_list.data[start];
        bool all_known = true;
        QualType want_plain = 0;
        for (u32 i = 0; i < listed && count < cap; ++i) {
            const u32 entry = start + 1 + 3 * i;
            u32 x = s->overload_list.data[entry];
            if (x == decl) continue;
            QualType other = s->overload_list.data[entry + 1];
            QualType plain = s->overload_list.data[entry + 2];
            if (other == 0) {
                // (Not known when listed, perhaps being read then: asked again.)
                QualType now = decl_type(s, x, 0);
                if (now == 0 || is_unresolved(s, now)) {
                    all_known = false;
                    continue;
                }
                other = canonical(s, now);
                plain = 0;
            }
            // ("__declspec(nothrow) void f(); void f() {}": the definition need not say it again.)
            if (other != want) {
                if (plain == 0) {
                    plain = type_without_noexcept(s, other);
                    if (s->overload_list.data[entry + 1] != 0) s->overload_list.data[entry + 2] = plain;
                }
                if (want_plain == 0) want_plain = type_without_noexcept(s, want);
                if (plain != want_plain) continue;
            }
            if (d.name == kNameConversion) {
                QualType a = conversion_target(s, decl, 0);
                QualType b = conversion_target(s, x, 0);
                if (a == 0 || b == 0 || canonical(s, a) != canonical(s, b)) {
                    all_known = all_known && a != 0 && b != 0;
                    continue;
                }
            }
            out[count++] = x;
        }
        if (count == 1 && all_known) s->declared_once.data[decl] = 1;
        return count;
    }
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && count < cap && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (x == decl || o.kind != d.kind || o.scope != d.scope) continue;
        if (o.flags & kDeclTemplated) continue;
        if (o.flags & kDeclSpecialization) continue;
        if (is_function) {
            QualType other = decl_type(s, x, 0);
            if (other == 0 || is_unresolved(s, other) || type_without_noexcept(s, other) != type_without_noexcept(s, type)) continue;
            if (d.name == kNameConversion) {
                QualType a = conversion_target(s, decl, 0);
                QualType b = conversion_target(s, x, 0);
                if (a == 0 || b == 0 || canonical(s, a) != canonical(s, b)) continue;
            }
        }
        out[count++] = x;
    }
    return count;
}

bool sema_declspec(Sema* s, u32 decl, Str word) {
    const Parser* p = s->p;
    const Decl& first = p->decls.data[decl];
    // Any declaration of it (a member's in its class too).
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, decl, all, 16);
    for (u32 i = 0; i < count; ++i) {
        const DeclSyntax* sx = syntax_or_null(s, all[i]);
        const bool of_object = p->decls.data[all[i]].kind != DeclKind::Class;
        if (sx != nullptr && (declspec_in(s, sx->spec_first, sx->spec_end, word, false, of_object) || declspec_in(s, sx->decl_first, sx->decl_end, word, true))) return true;
    }
    // A member of a class that says it: "class __declspec(dllexport) A". (Not a member
    // template's explicit specialization, which clang-cl exports only where it says so.)
    const Scope& scope = p->scopes.data[first.scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0) return false;
    if (first.kind == DeclKind::Function && (first.flags & kDeclSpecialization)) return false;
    u32 name = p->decls.data[scope.owner].tok;
    u32 head = name;
    for (u32 back = 0; head > 0 && back < 32; ++back) {
        Kw k = kw_at(s, head - 1);
        if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_) break;
        --head;
    }
    return head < name && declspec_in(s, head, name, word);
}

bool sema_declspec_own(Sema* s, u32 decl, Str word) {
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, decl, all, 16);
    for (u32 i = 0; i < count; ++i) {
        const DeclSyntax* sx = syntax_or_null(s, all[i]);
        if (sx != nullptr && declspec_in(s, sx->spec_first, sx->spec_end, word, false, s->p->decls.data[all[i]].kind != DeclKind::Class)) return true;
    }
    return false;
}

bool variable_is_extern(Sema* s, u32 var) {
    const Parser* p = s->p;
    // (Its declarations up to this one, a definition outside its namespace among them,
    // "const int64 NS::Offset = -1;" after "namespace NS { extern const int64 Offset; }".)
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, var, all, 16);
    for (u32 i = 0; i < count; ++i) {
        u32 x = all[i];
        const Decl& d = p->decls.data[x];
        const DeclSyntax* sx = x <= var && d.kind == DeclKind::Var ? syntax_or_null(s, x) : nullptr;
        if (sx == nullptr) continue;
        // ("extern "C" const T X = ...;": a linkage written for the one declaration, which is
        // extern as "extern" is.)
        if (sx->spec_first >= 2 && tok_is(s, sx->spec_first - 1, Tok::StringLiteral) && kw_at(s, sx->spec_first - 2) == Kw::extern_) return true;
        for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
            Tok kind = tok_at(s, tok).kind;
            if (kind == Tok::Less) break;
            if (kind == Tok::LBrace) {
                tok = skip_group(s, tok, sx->spec_end) - 1;  // (a class body's: its members')
                continue;
            }
            if (kind == Tok::LParen) {
                // An attribute's or a __declspec's parentheses.
                u32 depth = 0;
                for (; tok < sx->spec_end; ++tok) {
                    Tok inner = tok_at(s, tok).kind;
                    if (inner == Tok::LParen) ++depth;
                    if (inner == Tok::RParen && --depth == 0) break;
                }
                continue;
            }
            if (kw_at(s, tok) == Kw::extern_) return true;
        }
    }
    // ("__declspec(dllimport) int n;" declares, as cl has it: the variable is the DLL's.)
    const Decl& named = p->decls.data[var];
    if (named.init == 0 && p->scopes.data[named.scope].kind != ScopeKind::Class && sema_declspec(s, var, str_lit("dllimport"))) return true;
    return false;
}

namespace {

// Whether the initializer of `var`, a const number, pointer or pointer to a member (`c`) of a namespace, is computed when the program
// starts: not a number the evaluator works out, nor an address written as one. What reads `var` cannot compute it again: "const double
// Start = Now();".
bool computed_at_start(Sema* s, u32 var, const Type& c, u32 inst) {
    const Parser* p = s->p;
    const bool floating = c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble ||
                                                          c.builtin == Builtin::Float16 || c.builtin == Builtin::Float128 || c.builtin == Builtin::BFloat16);
    const bool pointer = c.kind == TypeKind::Pointer || c.kind == TypeKind::MemberPointer;
    if (!floating && !pointer && c.kind != TypeKind::Enum && (c.kind != TypeKind::Builtin || c.builtin == Builtin::Void || c.builtin == Builtin::NullPtr)) return false;
    if (has_specifier(s, var, Kw::constexpr_)) return false;
    u32 init = p->decls.data[var].init;
    while (p->nodes.data[init].kind == NodeKind::ParenInit || p->nodes.data[init].kind == NodeKind::InitList || p->nodes.data[init].kind == NodeKind::Paren) {
        init = p->nodes.data[init].first;
        if (init == 0 || p->nodes.data[init].next != 0) return true;  // ("const float Zero{};")
    }
    if (floating) {
        double number = 0;
        return !eval_floating_node(s, init, Env{inst, 0}, &number);
    }
    // (A literal, through casts too, or "&x": read as what it is.)
    for (u32 inner = init, steps = 0; pointer && steps < 8 && inner != 0; ++steps) {
        const Node& n = p->nodes.data[inner];
        if (n.kind == NodeKind::String || n.kind == NodeKind::Nullptr || n.kind == NodeKind::Lambda) return false;
        if (n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Amp && n.first != 0 && p->nodes.data[n.first].kind == NodeKind::Name) return false;
        if (n.kind == NodeKind::Paren) {
            inner = n.first;
        } else if ((n.kind == NodeKind::CStyleCast || n.kind == NodeKind::NamedCast) && n.first != 0) {
            inner = p->nodes.data[n.first].next;
        } else {
            break;
        }
    }
    Value value = {};
    Why why = Why::None;
    return !eval_node(s, init, Env{inst, 0}, &value, &why) || (pointer && value.object != 0);
}

bool mangle_variable(Mangler* m, u32 var) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    bool binding_object = d.kind == DeclKind::Decomposition;
    char number[16] = {};
    if (!binding_object && (d.name == 0 || d.name >= kNameSpecial)) return false;
    QualType type = decl_type(s, var, m->inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    QualType q = canonical(s, type);
    const Type c = type_of(s, q);
    // A const variable of a namespace is the translation unit's own: its name is not mangled
    // for anyone else, and is not written here.
    // (Unless it is declared extern, here or before: "extern const int n;", or exported.)
    const bool own_const = (qt_quals(q) & (kQualConst | kQualVolatile)) == kQualConst;
    // (An inline one is the program's, and an object of a class has a name, its own, that the
    // module defines it by.)
    bool inline_var = false;
    const DeclSyntax* vx = syntax_or_null(s, var);
    for (u32 tok = vx != nullptr ? vx->spec_first : 0; vx != nullptr && tok < vx->spec_end && !inline_var; ++tok) inline_var = kw_at(s, tok) == Kw::inline_;
    // (Nor is a variable template's specialization the translation unit's own: a template is
    // no such variable, "template <class T> constexpr T Max = ...".)
    bool of_var_template = m->inst != 0 && s->insts.data[m->inst].tmpl != 0 && p->decls.data[s->insts.data[m->inst].tmpl].kind == DeclKind::VarTemplate;
    if (p->scopes.data[d.scope].kind != ScopeKind::Class && own_const && !variable_is_extern(s, var) && !inline_var && c.kind != TypeKind::Record &&
        c.kind != TypeKind::Closure && c.kind != TypeKind::Vector && !of_var_template && !binding_object && !sema_declspec(s, var, str_lit("dllexport"))) {
        // (But one whose value is computed when the program starts, "const int32 Id = Register(...)", is a variable the module
        // defines, named as any other.)
        bool computed = d.init != 0 && (d.flags & kDeclTemplated) == 0 && computed_at_start(s, var, c, m->inst);
        // (Or a vector made by a call, "static const __m128i c_bias_16 = _mm_set1_epi16(...)".)
        if (c.kind == TypeKind::Vector && d.init != 0 && p->nodes.data[d.init].kind != NodeKind::ParenInit && p->nodes.data[d.init].kind != NodeKind::InitList &&
            (d.flags & kDeclTemplated) == 0) {
            computed = true;
        }
        if (!computed && !s->names_constants) return false;
    }
    put(m, '?');
    const Inst* in = m->inst != 0 ? &s->insts.data[m->inst] : nullptr;
    if (in != nullptr && in->tmpl != 0 && p->decls.data[in->tmpl].kind == DeclKind::VarTemplate) {
        // A variable template's specialization: named with its arguments, as a function
        // template's is; its scopes are read in the instance around it.
        u32 around = in->parent;
        if (!put_template_name(m, d.name, m->inst, true)) return false;
        // (One declared static is this object file's, though the generator makes it as any other. An
        // explicit specialization has linkage of its own: "static" on the template is not on it.)
        const bool specialized = (d.flags & kDeclSpecialization) && !(d.flags & kDeclTemplated);
        if (!specialized && shared_namespace(p, p->decls.data[in->tmpl].scope) && sema_static_template(s, var, m->inst)) put_own_mark(m);
        if (!put_scope(m, var, around)) return false;
    } else {
        if (binding_object) {
            // "?$S1@@3PAHA", as clang names it: the number counts the namespaces' structured
            // bindings in the order declared.
            u32 ordinal = 0;
            for (u32 x = 1; x <= var; ++x) {
                const Decl& other = p->decls.data[x];
                ordinal += other.kind == DeclKind::Decomposition && p->scopes.data[other.scope].kind == ScopeKind::Namespace ? 1u : 0u;
            }
            int len = std::snprintf(number, sizeof(number), "$S%u", ordinal);
            put_name(m, Str{number, static_cast<u64>(len)});
        } else {
            put_name(m, ident_text(s, d.name));
        }
        u32 placed = d.scope;
        if (d.flags & kDeclLocal) {
            // (Declared extern in a block: the namespace's around it.)
            for (u32 steps = 0; placed != 0 && p->scopes.data[placed].kind != ScopeKind::Namespace && steps < 256; ++steps) placed = p->scopes.data[placed].parent;
            if (placed == 0) return false;
        }
        u32 first = var;
        if (p->scopes.data[placed].reserved & kScopeOpenedAround) {
            u32 all[16] = {};
            const u32 count = sema_redeclarations(s, var, all, 16);
            for (u32 i = 0; i < count; ++i) first = all[i] < first ? all[i] : first;
        }
        if (!put_scopes(m, placed, m->inst, first)) return false;
    }
    if (p->scopes.data[d.scope].kind == ScopeKind::Class) {
        u8 access = d.reserved & kDeclAccessMask;
        u32 owner = p->scopes.data[d.scope].owner;
        if (access == 0 || d.parent != owner) {
            // A static member's definition outside its class: its declaration in the class
            // says how it may be reached.
            const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
            u8 declared = 0;
            for (u32 x = latest != nullptr ? *latest : 0; x != 0 && declared == 0; x = p->decls.data[x].prev_named) {
                const Decl& other = p->decls.data[x];
                if (other.kind == DeclKind::Var && other.scope == d.scope && other.parent == owner) declared = other.reserved & kDeclAccessMask;
            }
            if (declared != 0) access = declared;
        }
        if (access == 0) return false;
        put(m, access == kDeclPrivate ? '0' : access == kDeclProtected ? '1' : '2');
    } else {
        put(m, '3');
    }
    if (c.kind == TypeKind::Array) {
        // An array is written as a pointer to its element would be, "PA" (to a const one,
        // "QB"), then the element, then the element's qualifiers again. An array of arrays is
        // not written yet.
        QualType element = canonical(s, c.a);
        u32 quals = qt_quals(element) | qt_quals(q);
        if (type_of(s, element).kind == TypeKind::Array) return put_array_of_arrays(m, type);
        if (type_of(s, element).kind == TypeKind::Function) return false;
        put_array_pointer(m, quals);
        if (!put_type(m, type_of(s, element).kind == TypeKind::Pointer ? written_element(s, type, element) : element & ~kQualMask, false)) return false;
        put(m, qualifier_code(quals));
        return true;
    }
    if (c.kind == TypeKind::Function) return false;
    // (As written, so that a function pointed to keeps its parameters' qualifiers.)
    if (!put_type(m, type, false)) return false;
    if (c.kind == TypeKind::MemberPointer) {
        // A pointer to a member: "E", "Q" (or what qualifies a member object) and the class
        // again, "?mp@@3PEQM@N@@HEQ12@" as clang-cl names it.
        QualType member = canonical(s, c.a);
        u32 mq = type_of(s, member).kind == TypeKind::Function ? 0 : member_qualifiers(s, member);
        put(m, 'E');
        put(m, static_cast<char>('Q' + ((mq & kQualConst) ? 1 : 0) + ((mq & kQualVolatile) ? 2 : 0)));
        // (The class as a type is named with a letter for its key first, which is not written here.)
        u64 at = arena_pos(m->out);
        if (!put_type(m, canonical(s, c.b) & ~kQualMask, false)) return false;
        u64 end = arena_pos(m->out);
        if (end <= at) return false;
        char* text = reinterpret_cast<char*>(m->out->base) + at;
        std::memmove(text, text + 1, end - at - 1);
        arena_reset_to(m->out, end - 1);
        return true;
    }
    // After the type: for a pointer or a reference, that it is a 64-bit one and the qualifiers
    // of what it points to; for anything else, the variable's own. (Those of an array's elements are not
    // its own: "extern const char (&r)[4];" is "...EA" as cl names it, though clang says "...EB".)
    bool pointer = c.kind == TypeKind::Pointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
    if (pointer) put(m, 'E');
    put(m, qualifier_code(pointer ? qt_quals(canonical(s, c.a)) : qt_quals(q)));
    return true;
}

}  // namespace

namespace {

// Which of the function's scopes that can hold declarations the variable `var` is declared in,
// counted from 1 as clang's parser numbers them for Microsoft's names: the body, then each
// block, each "if", "while", "for", "switch" and handler, and each statement an "if", a
// "while" or a "do" governs (a block so governed counts twice: once for being governed, once
// as a block). What a "for" or a "switch" governs counts only if it is a block. The
// statements at `node` are in scope `current`; *opened is how many have been counted. True
// with *found when the variable's declaration is come to.
bool scope_of_local(const Parser* p, u32 node, u32 var, u32 current, u32* opened, u32* found, u32 depth) {
    if (node == 0 || depth > 256) return false;
    const Node& n = p->nodes.data[node];
    // A statement governed by an "if", a "while" or a "do": counted, and a block then counts itself.
    auto governed = [&](u32 child, u32 around) -> bool {
        if (child == 0) return false;
        u32 own = ++*opened;
        return scope_of_local(p, child, var, p->nodes.data[child].kind == NodeKind::Compound ? around : own, opened, found, depth + 1);
    };
    switch (n.kind) {
        case NodeKind::DeclStmt:
            if (var >= n.ref && var < n.extra) {
                *found = current;
                return true;
            }
            return false;
        case NodeKind::Body:
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (p->nodes.data[child].kind != NodeKind::MemInit && scope_of_local(p, child, var, current, opened, found, depth + 1)) return true;
            }
            return false;
        case NodeKind::Compound: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::If: {
            u32 own = ++*opened;
            // "if consteval": its blocks only. Else an initializer if it has one, the condition, then the statements.
            u32 heads = n.op >= 2 ? 0 : (n.reserved & 1) ? 2 : 1;
            u32 at = 0;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next, ++at) {
                if (at < heads ? scope_of_local(p, child, var, own, opened, found, depth + 1) : governed(child, own)) return true;
            }
            return false;
        }
        case NodeKind::While: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (child == n.last ? governed(child, own) : scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Switch:
        case NodeKind::For:
        case NodeKind::RangeFor: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Do: return governed(n.first, current);
        case NodeKind::Handler:
        case NodeKind::SehExcept: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Try:
        case NodeKind::SehTry:
        case NodeKind::SehFinally:
        case NodeKind::Label:
        case NodeKind::Case:
        case NodeKind::Default:
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, current, opened, found, depth + 1)) return true;
            }
            return false;
        default: return false;  // an expression, or a statement with none inside (a lambda's body is another function's)
    }
}

}  // namespace

bool object_place_steps(Sema* s, QualType type, u64 offset, QualType to, PlaceStep* steps, u32* count) {
    return place_steps(s, type, offset, to, steps, count);
}

bool sema_mangle_parameter_object(Sema* s, const TArg& arg, Arena* out) {
    if (arg.kind != ArgKind::Value || arg.reserved != kArgParamObject || canonical_type(s, arg.type).kind != TypeKind::Record) return false;
    u32 length = 0;
    const Value* slots = constant_object_slots(s, static_cast<u32>(arg.value), &length);
    if (slots == nullptr) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    u32 at = 0;
    put(&m, str_lit("??__N"));
    if (!put_object_value(&m, arg.type, slots, length, &at, true, 0)) return false;
    put(&m, '@');
    return true;
}

bool sema_mangle_static_local(Sema* s, u32 var, u32 fn, u32 inst, QualType type, Arena* out, u32 lambda, u32 bind) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    // (A structured binding's object has no name: "$S1", "$S2"... in the order the function
    // declares them.)
    const bool binding_object = d.kind == DeclKind::Decomposition;
    if (!binding_object && (d.name == 0 || d.name >= kNameSpecial)) return false;
    char number[16] = {};
    u32 opened = 0;
    u32 scope = 0;
    // (In a lambda's body, its scopes are counted in that body, which is its call operator's.)
    u32 body = lambda != 0 ? p->nodes.data[lambda].last : p->decls.data[fn].init;
    if (!scope_of_local(p, body, var, 0, &opened, &scope, 0) || scope == 0) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.inst = inst;
    u64 start = out->pos;
    // The variable's name, the scope it is in (the function's own is written 1), the
    // function's whole name, then "4" and the variable's type as a variable of a namespace
    // has it.
    put(&m, '?');
    if (binding_object) {
        u32 ordinal = 0;
        for (u32 x = fn; x <= var; ++x) ordinal += p->decls.data[x].kind == DeclKind::Decomposition ? 1u : 0u;
        int len = std::snprintf(number, sizeof(number), "$S%u", ordinal);
        put_name(&m, Str{number, static_cast<u64>(len)});
    } else {
        put_name(&m, ident_text(s, d.name));
    }
    put(&m, '?');
    put_number(&m, static_cast<i64>(scope) + 1);
    put(&m, '?');
    // (In a function template's instance the program specializes itself, "template <> const
    // Desc& Get<int>() { static Desc D; ... }": the function named as that instance, as
    // sema_mangle names it.)
    u32 named = fn;
    if (lambda == 0 && p->decls.data[fn].kind == DeclKind::Function && (p->decls.data[fn].flags & kDeclSpecialization) && inst != 0) {
        u32 tmpl = s->insts.data[inst].tmpl;
        const Decl& td = p->decls.data[tmpl];
        if (tmpl != 0 && td.kind == DeclKind::FunctionTemplate && td.name == p->decls.data[fn].name && td.target != 0) named = td.target;
    }
    // (A lambda's: its call operator, "??R<lambda_1>@?0??f@@YAHXZ@QEBA?A?<auto>@@XZ", as clang has it.)
    bool ok = lambda != 0 ? put_lambda_call(&m, lambda, inst, false, bind) : mangle_function(&m, named);
    if (ok && type == 0) type = decl_type(s, var, inst);
    ok = ok && type != 0 && !is_unresolved(s, type);
    if (ok) {
        QualType q = canonical(s, type);
        const Type c = type_of(s, q);
        put(&m, str_lit("@4"));
        if (c.kind == TypeKind::Array) {
            // (An array, as a variable of a namespace that is one has it.)
            QualType element = canonical(s, c.a);
            u32 quals = qt_quals(element) | qt_quals(q);
            if (type_of(s, element).kind == TypeKind::Array) {
                ok = put_array_of_arrays(&m, type);
            } else {
                ok = type_of(s, element).kind != TypeKind::Function;
                if (ok) put_array_pointer(&m, quals);
                // (An element that is a const pointer is written as one, "Q".)
                ok = ok && put_type(&m, type_of(s, element).kind == TypeKind::Pointer ? written_element(s, type, element) : element & ~kQualMask, false);
                if (ok) put(&m, qualifier_code(quals));
            }
        } else {
            ok = c.kind != TypeKind::Function && put_type(&m, type, false);  // (as written: see mangle_variable)
            bool pointer = c.kind == TypeKind::Pointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
            if (ok && pointer) put(&m, 'E');
            if (ok) put(&m, qualifier_code(pointer ? qt_quals(canonical(s, c.a)) : qt_quals(q)));
        }
    }
    if (!ok) out->pos = start;
    return ok;
}

bool sema_mangle_class(Sema* s, QualType record, Arena* out) {
    if (record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    u64 start = out->pos;
    // As a type it is its key's letter and then this.
    bool ok = put_type(&m, canonical(s, record) & ~kQualMask, false);
    if (!ok || out->pos - start < 2) {
        out->pos = start;
        return false;
    }
    u8* text = out->base + start;
    std::memmove(text, text + 1, out->pos - start - 1);
    --out->pos;
    return true;
}

bool sema_mangle_table(Sema* s, QualType record, const Entity* path, u32 path_len, bool vbtable, Arena* out) {
    if (record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record || path_len > 4) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    u64 start = out->pos;
    put(&m, vbtable ? str_lit("??_8") : str_lit("??_7"));
    // Each class as a type is its key's letter and then its name: the letters are taken out
    // once all is written (the names remembered for back-references point into the text).
    u64 letters[5] = {};
    u32 letter_count = 0;
    letters[letter_count++] = out->pos;
    bool ok = put_type(&m, canonical(s, record) & ~kQualMask, false);
    if (ok) put(&m, vbtable ? str_lit("7B") : str_lit("6B"));
    for (u32 i = 0; i < path_len && ok; ++i) {
        QualType named = type_record(s, tag_key(s, path[i].decl), path[i].inst);
        ok = named != 0 && !is_unresolved(s, named) && canonical_type(s, named).kind == TypeKind::Record;
        letters[letter_count++] = out->pos;
        ok = ok && put_type(&m, canonical(s, named) & ~kQualMask, false);
    }
    if (ok) put(&m, '@');
    if (!ok) {
        out->pos = start;
        return false;
    }
    for (u32 i = letter_count; i-- > 0;) {
        std::memmove(out->base + letters[i], out->base + letters[i] + 1, out->pos - letters[i] - 1);
        --out->pos;
    }
    return true;
}

bool sema_mangle_type(Sema* s, QualType type, Arena* out, bool unmarked) {
    if (type == 0 || is_unresolved(s, type)) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.unmarked = unmarked;
    u64 start = out->pos;
    // (An array or a function type itself, "typeid(int[3])": as a template's argument, the array's elements without their qualifiers.)
    const TypeKind kind = canonical_type(s, type).kind;
    TArg alone = {};
    alone.kind = ArgKind::Type;
    alone.type = type;
    const bool ok = kind == TypeKind::Array      ? put_array_type(&m, canonical(s, type), false)
                    : kind == TypeKind::Function ? put_template_arg(&m, alone, 0)
                                                 : put_type(&m, canonical(s, type), false);
    if (!ok || out->pos == start) {
        out->pos = start;
        return false;
    }
    return true;
}

// The copy constructor or the destructor of a lambda's closure: "??0<lambda_1>@?0??f@@YAXXZ@QEAA@AEBV0?0??1@YAXXZ@@Z".
static bool mangle_closure_special(Sema* s, QualType closure, u32 kind, Arena* out) {
    if (kind != kSpecialCopy && kind != kSpecialDestructor) return false;
    const QualType self = canonical(s, closure) & ~kQualMask;
    const QualType param = type_reference(s, self | kQualConst, false);
    const QualType function = type_function(s, type_builtin(s, Builtin::Void), &param, kind == kSpecialCopy ? 1 : 0, 0);
    Mangler m = {};
    m.s = s;
    m.out = out;
    const u64 start = out->pos;
    put(&m, str_from_cstr(kind == kSpecialCopy ? "??0" : "??1"));
    // (Its name and the scopes around it are those of its type, "V<lambda_1>@...", without the letter.)
    const u64 name = out->pos;
    bool ok = put_type(&m, self, false) && out->pos > name;
    if (ok) {
        std::memmove(out->base + name, out->base + name + 1, out->pos - name - 1);
        --out->pos;
        put(&m, str_lit("QEA"));
        ok = put_function(&m, canonical_type(s, function), true, 0);
    }
    if (!ok) out->pos = start;
    return ok;
}

bool sema_mangle_special(Sema* s, QualType record, u32 kind, bool is_virtual, Arena* out) {
    if (record != 0 && !is_unresolved(s, record) && canonical_type(s, record).kind == TypeKind::Closure)
        return mangle_closure_special(s, record, kind, out);
    if (record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record) return false;
    const Parser* p = s->p;
    const Type ct = canonical_type(s, record);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, ct.a, ct.d, &def, &env, &why) || p->decls.data[def].own_scope == 0) return false;
    QualType self = canonical(s, record) & ~kQualMask;
    QualType params[1] = {};
    u32 count = 0;
    QualType result = type_builtin(s, Builtin::Void);
    const char* code = "0";
    switch (kind) {
        case kSpecialDefault: break;
        case kSpecialCopy: params[count++] = type_reference(s, copied_from_nonconst(s, self, false) ? self : self | kQualConst, false); break;
        case kSpecialMove: params[count++] = type_reference(s, self, true); break;
        case kSpecialCopyAssign:
            code = "4";
            result = type_reference(s, self, false);
            params[count++] = type_reference(s, copied_from_nonconst(s, self, true) ? self : self | kQualConst, false);
            break;
        case kSpecialMoveAssign:
            code = "4";
            result = type_reference(s, self, false);
            params[count++] = type_reference(s, self, true);
            break;
        case kSpecialDestructor: code = "1"; break;
        default: return false;
    }
    bool special = kind != kSpecialCopyAssign && kind != kSpecialMoveAssign;
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.inst = env;
    u64 start = out->pos;
    put(&m, str_lit("??"));
    put(&m, str_from_cstr(code));
    // The class's name and the scopes around it, as a member's.
    QualType function = type_function(s, result, params, count, 0);
    bool ok = put_scopes(&m, p->decls.data[def].own_scope, env, 0);
    if (ok) {
        put(&m, is_virtual ? 'U' : 'Q');
        put(&m, 'E');
        put(&m, 'A');
        ok = put_function(&m, canonical_type(s, function), special, 0);
    }
    if (!ok) out->pos = start;
    return ok;
}

// A member of a class template's partial specialization defined outside it, "C<T, void>::f",
// which is placed among the class template's own: its declaration in the partial
// specialization, the one whose definition it is in `inst`. Else `fn` itself.
static u32 partial_member_declaration(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (inst == 0 || (d.kind != DeclKind::Function && d.kind != DeclKind::Var) || d.name == 0) return fn;
    u32 placed = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate ? d.parent : fn;
    const Decl& pd = p->decls.data[placed];
    const Scope& scope = p->scopes.data[pd.scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0 || pd.parent == scope.owner) return fn;
    // (A class template only ever declared, and defined by its specializations, lends the
    // first of those's scope to "A<T>::" qualifiers: the members defined outside any of them
    // are placed there.)
    if ((p->decls.data[scope.owner].flags & kDeclSpecialization) && scope_lent_by(s, scope.owner) == 0) return fn;
    // (The partial specialization is what the instance it is a member of was made from.)
    for (u32 i = inst, depth = 0; i != 0 && depth < 4; i = s->insts.data[i].parent, ++depth) {
        u32 pattern = s->insts.data[i].pattern;
        if (pattern == 0 || p->decls.data[pattern].kind != DeclKind::Class || !(p->decls.data[pattern].flags & kDeclSpecialization) || is_explicit_specialization(s, pattern)) continue;
        // (Of a class in it, "template <> template <class U> int A<int*>::O::f(U)": its own O.)
        const u32 within = scope_lent_by(s, scope.owner) == 0 ? specialized_member_class(s, scope.owner, i) : 0;
        u32 own = p->decls.data[within != 0 ? within : pattern].own_scope;
        const u32* members = own != 0 ? p->names.find((u64{own} << 32) | pd.name) : nullptr;
        for (u32 y = members != nullptr ? *members : 0, count = 0; y != 0 && count < 64; y = p->decls.data[y].prev_named, ++count) {
            const Decl& yd = p->decls.data[y];
            if (yd.scope != own || yd.kind != pd.kind) continue;
            if (d.kind == DeclKind::Var) return y;  // (the one variable of that name)
            u32 member = yd.kind == DeclKind::FunctionTemplate ? yd.target : y;
            if (member != 0 && member != fn && definition_of(s, member, inst) == fn) return member;
        }
        break;
    }
    return fn;
}

u32 member_declaration(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    // (A member template's instance that the program specializes itself, "template <> template <> int
    // S<char *>::t<int>()": declared, "static" and all, as the template's own function is.)
    if (inst != 0 && (p->decls.data[fn].flags & kDeclSpecialization) && specialized_member_inst(s, fn) != 0) {
        const u32 tmpl = s->insts.data[inst].tmpl;
        const Decl& td = p->decls.data[tmpl];
        if (tmpl != 0 && td.kind == DeclKind::FunctionTemplate && td.name == p->decls.data[fn].name && td.target != 0 &&
            p->scopes.data[td.scope].kind == ScopeKind::Class) {
            return member_declaration(s, td.target, inst);
        }
    }
    const Scope& scope = p->scopes.data[p->decls.data[fn].scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0) return fn;
    // (A member of a partial specialization defined outside it, "template <class T> int
    // TI<T*>::G(int a)": its declaration in that specialization, "static int G(int a);".)
    if (u32 partial = partial_member_declaration(s, fn, inst); partial != fn) return partial;
    u32 declared = in_class_declaration(s, fn, scope.owner, inst);
    return declared != 0 ? declared : fn;
}

// For a function defined outside an explicit specialization of a class template whose name the
// parser read as the template's ("TStaticGetTypeLayoutHelper<TIndexedPtr<FShaderType>>::Do()",
// through an alias template): the specialization's own member it defines, of its name and as
// many parameters. 0 if there is none.
static u32 specialization_member(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || inst == 0 || (d.flags & kDeclSpecialization)) return 0;
    const Scope& scope = p->scopes.data[d.scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0 || !(p->decls.data[scope.owner].flags & kDeclTemplated)) return 0;
    u32 def = s->insts.data[inst].pattern;
    if (def == 0 || def == scope.owner || p->decls.data[def].kind != DeclKind::Class || !is_explicit_specialization(s, def)) return 0;
    QualType type = decl_type(s, decl, inst);
    u32 count = type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Function ? canonical_type(s, type).c : 0xFFFFFFFFu;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& cd = p->decls.data[child];
        if (cd.kind != DeclKind::Function || cd.name != d.name || (cd.flags & (kDeclTemplated | kDeclFriend))) continue;
        QualType ct = decl_type(s, child, 0);
        if (ct != 0 && !is_unresolved(s, ct) && canonical_type(s, ct).kind == TypeKind::Function && canonical_type(s, ct).c == count) return child;
    }
    return 0;
}

u32 sema_specialization_member(Sema* s, u32 decl, u32 inst) { return specialization_member(s, decl, inst); }

static bool mangle_uncached(Sema* s, u32 decl, u32 inst, Arena* out, Mangler* within) {
    const Parser* p = s->p;
    // (Named as the explicit specialization's member it defines.)
    if (u32 own = specialization_member(s, decl, inst); own != 0) return sema_mangle(s, own, inst, out) || sema_mangle(s, own, 0, out);
    if (p->decls.data[decl].kind == DeclKind::Function && (p->decls.data[decl].flags & kDeclSpecialization) && inst != 0) {
        // A function template's instance the program specializes itself: named as the
        // instance, by the template's own function.
        u32 tmpl = s->insts.data[inst].tmpl;
        const Decl& td = p->decls.data[tmpl];
        if (tmpl != 0 && td.kind == DeclKind::FunctionTemplate && td.name == p->decls.data[decl].name && td.target != 0) decl = td.target;
    }
    decl = partial_member_declaration(s, decl, inst);
    const Decl& d = p->decls.data[decl];
    // (A structured binding outside a function: its hidden object is a variable of the namespace.)
    bool binding_object = d.kind == DeclKind::Decomposition && s->p->scopes.data[d.scope].kind == ScopeKind::Namespace;
    // (So is each name of one of a tuple-like class, a reference.)
    bool binding_reference = d.kind == DeclKind::Binding && s->p->scopes.data[d.scope].kind == ScopeKind::Namespace;
    if (d.kind != DeclKind::Function && d.kind != DeclKind::Var && !binding_object && !binding_reference) return false;
    // (A member function defined for one instance of its class template, "template <> void
    // C<int>::f() {}", is that instance's member like any other.)
    // (Or a static data member's, "template <> const FVector3f FVector3f::ZeroVector(0, 0, 0);",
    // named through an alias of the instance.)
    bool for_instance = (d.kind == DeclKind::Function || d.kind == DeclKind::Var) && (d.flags & kDeclSpecialization) && inst != 0 && specialized_member_inst(s, decl) == inst;
    // (So is a variable template's specialization chosen for an instance, "template <class T>
    // constexpr X v<T*> = ...": named as the template's instance.)
    if (d.kind == DeclKind::Var && (d.flags & kDeclSpecialization) && inst != 0 && s->insts.data[inst].pattern == decl && s->insts.data[inst].tmpl != 0 &&
        p->decls.data[s->insts.data[inst].tmpl].kind == DeclKind::VarTemplate) {
        for_instance = true;
    }
    if ((d.flags & kDeclSpecialization) && !for_instance) return false;
    // (A function declared in a block is the namespace's: named as that one.)
    bool local_function = d.kind == DeclKind::Function && (d.flags & kDeclLocal) && !(d.flags & (kDeclLambda | kDeclHidden | kDeclTemplated));
    // (So is a variable declared extern in a block.)
    bool local_extern = d.kind == DeclKind::Var && (d.flags & kDeclLocal) && !(d.flags & (kDeclHidden | kDeclLambda)) && variable_is_extern(s, decl);
    if ((d.flags & (kDeclLocal | kDeclHidden | kDeclLambda)) && !local_function && !local_extern) return false;
    // A member of a class template, or a function template's function, is named in an instance.
    // (Except a function declared in a function template's body whose type names no template parameter: it is the namespace's.)
    bool same_everywhere = false;
    if (local_function) {
        QualType written = decl_type_written(s, decl);
        same_everywhere = written != 0 && !is_unresolved(s, written);
    }
    if (inst == 0 && ((d.flags & kDeclTemplated) || decl_is_dependent(s, decl)) && !same_everywhere) return false;
    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
        const Inst& in = s->insts.data[i];
        if (in.flags & (kInstDependent | kInstRaw)) return false;
        for (u32 k = 0; k < in.arg_count; ++k) {
            if (arg_is_dependent(s, s->targs.data[in.first_arg + k])) return false;
        }
        for (u32 k = 0; k < in.bind_count; ++k) {
            if (arg_is_dependent(s, s->targs.data[in.first_bind + k])) return false;
        }
    }
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.inst = inst;
    if (within != nullptr) {
        for (u32 i = 0; i < within->name_count; ++i) {
            m.names[i] = within->names[i];
            m.name_insts[i] = within->name_insts[i];
        }
        m.name_count = within->name_count;
    }
    u64 start = out->pos;
    bool ok = false;
    // A function declared static is the translation unit's own, and is mangled whatever
    // linkage is asked for around it.
    u32 first = d.kind == DeclKind::Function ? first_declaration(s, decl) : decl;
    const DeclSyntax* sx = syntax_or_null(s, first);
    bool internal = d.kind == DeclKind::Function && sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
    // (A variable declared extern "C" keeps the name where it is defined without saying so.)
    bool c_linkage = (p->decls.data[first].reserved & kDeclCLinkage) != 0;
    if (!c_linkage && d.kind == DeclKind::Var && p->scopes.data[d.scope].kind == ScopeKind::Namespace) {
        u32 all[16] = {};
        u32 count = sema_redeclarations(s, decl, all, 16);
        for (u32 i = 0; i < count && !c_linkage; ++i) c_linkage = (p->decls.data[all[i]].reserved & kDeclCLinkage) != 0;
    }
    // (A function declared again in a block, "int abs(int);" in a function's body, keeps the linkage
    // its namespace's declaration gave it, [dcl.link]/6.)
    if (!c_linkage && local_function && !p->lang_c && d.name != 0 && d.name < kNameSpecial) {
        u32 around = d.scope;
        while (around != 0 && p->scopes.data[around].kind != ScopeKind::Namespace) around = p->scopes.data[around].parent;
        const QualType type = decl_type(s, decl, inst);
        const u32* latest = p->names.find((u64{around} << 32) | d.name);
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 256 && !c_linkage; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& other = p->decls.data[x];
            if (other.kind != DeclKind::Function || other.scope != around || !(other.reserved & kDeclCLinkage)) continue;
            const QualType other_type = decl_type(s, x, 0);
            c_linkage = type != 0 && other_type != 0 && type_without_noexcept(s, other_type) == type_without_noexcept(s, type);
        }
    }
    // (The program's entry points in the global namespace, "int main(int, const char**)": the
    // name itself, as MSVC has it, whatever their parameters.)
    if (!c_linkage && d.kind == DeclKind::Function && d.name != 0 && d.name < kNameSpecial && p->scopes.data[d.scope].parent == 0 &&
        p->scopes.data[d.scope].kind == ScopeKind::Namespace) {
        Str name = ident_text(s, d.name);
        c_linkage = str_eq(name, str_lit("main")) || str_eq(name, str_lit("wmain")) || str_eq(name, str_lit("WinMain")) ||
                    str_eq(name, str_lit("wWinMain")) || str_eq(name, str_lit("DllMain"));
    }
    // (An operator function's name is not one C has: it is mangled as C++'s in "extern "C"" too.)
    if (c_linkage && (d.name == 0 || d.name >= kNameSpecial)) c_linkage = false;
    // (A member of a class written inside extern "C" { }: its name has C++ linkage, [dcl.link].)
    if (c_linkage && p->scopes.data[d.scope].kind == ScopeKind::Class) c_linkage = false;
    if (p->lang_c && d.kind == DeclKind::Function && expr_says_overloadable(s, decl)) {
        // (__attribute__((overloadable)): C++'s name, marked as C's after the function's own, "?f@@$$J0YAHH@Z".)
        const u64 from = arena_pos(m.out);
        ok = mangle_function(&m, decl) && (internal || mark_c_overload(&m, from));  // (a static one unmarked, as clang has it)
    } else if (c_linkage && (!internal || p->lang_c)) {
        // C linkage: the name itself. (In C, a static function's too, as clang names it: the
        // file has one function of each name.)
        // (One declared in a block, "extern void abort(void);" in main: the namespace's.)
        if (d.name != 0 && d.name < kNameSpecial && (p->scopes.data[d.scope].kind == ScopeKind::Namespace || local_function || local_extern)) {
            put(&m, ident_text(s, d.name));
            ok = true;
        }
    } else if (d.kind == DeclKind::Function) {
        ok = mangle_function(&m, decl);
    } else {
        ok = mangle_variable(&m, decl);
    }
    if (!ok) out->pos = start;
    if (ok && within != nullptr) {
        for (u32 i = 0; i < m.name_count; ++i) {
            within->names[i] = m.names[i];
            within->name_insts[i] = m.name_insts[i];
        }
        within->name_count = m.name_count;
    }
    return ok;
}

namespace {

bool mangle_in_names(Mangler* m, u32 decl, u32 inst) { return mangle_uncached(m->s, decl, inst, m->out, m); }

}  // namespace

// A name, once found, is kept: the generator asks for a function's again at every call of it.
// (One not found is not: it may be once more of the program is known.)
bool sema_mangle(Sema* s, u32 decl, u32 inst, Arena* out) {
    u64 key = (u64{inst} << 32) | decl;
    if (const u64* kept = s->mangled.find(key)) {
        u32 len = static_cast<u32>(*kept >> 32);
        std::memcpy(arena_push(out, len, 1), s->mangled_text.data + static_cast<u32>(*kept), len);
        return true;
    }
    u64 start = out->pos;
    // (Beside one that differs only in "pass_object_size", which clang names apart and we do not:
    // no name, so that neither is generated or called.)
    if (s->p->decls.data[decl].kind == DeclKind::Function && object_size_twin(s, decl)) return false;
    if (!mangle_uncached(s, decl, inst, out, nullptr)) return false;
    u32 len = static_cast<u32>(out->pos - start);
    u64 at = s->mangled_text.count;
    s->mangled_text.append(reinterpret_cast<const char*>(out->base) + start, len);
    s->mangled.put(key, (u64{len} << 32) | at);
    return true;
}

bool sema_mangle_constant(Sema* s, u32 decl, Arena* out) {
    const bool before = s->names_constants;
    s->names_constants = true;
    const bool ok = sema_mangle(s, decl, 0, out);
    s->names_constants = before;
    return ok;
}

bool sema_mangle_thunk(Sema* s, u32 fn, u32 inst, u32 sig, u32 sig_inst, Str access, Arena* out) {
    if (u32 own = specialization_member(s, fn, inst); own != 0) fn = own;
    fn = partial_member_declaration(s, fn, inst);
    const Decl& d = s->p->decls.data[fn];
    if (d.kind != DeclKind::Function || sig == 0 || access.len == 0) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.inst = inst;
    m.thunk_access = access;
    m.thunk_sig = sig;
    m.thunk_sig_inst = sig_inst;
    u64 start = out->pos;
    bool ok = mangle_function(&m, fn);
    if (!ok) out->pos = start;
    return ok;
}

Str sema_print_mangled(Sema* s, Arena* arena) {
    const Parser* p = s->p;
    u64 start = arena->pos;
    // Every record laid out first, for the specializations that instantiates: their members
    // are named below. What it writes is dropped.
    // Every body typed too, which finds the function templates' specializations that calls
    // resolved to and the classes only a body names.
    sema_print_layouts(s, arena);
    sema_print_expression_types(s, arena);
    arena->pos = start;
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Function && d.kind != DeclKind::Var) continue;
        ScopeKind where = p->scopes.data[d.scope].kind;
        if (where != ScopeKind::Namespace && where != ScopeKind::Class) continue;
        if (sema_mangle(s, decl, 0, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
    }
    // The members of the class template specializations that were instantiated: the functions
    // and static variables each one's definition declares.
    for (u32 inst = 1; inst < s->insts.count; ++inst) {
        const Inst in = s->insts.data[inst];
        if (!(in.flags & kInstChosen) || (in.flags & (kInstDependent | kInstRaw)) || in.pattern == 0 || in.arg_count == 0 || in.parent != 0) continue;
        if (in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate || p->decls.data[in.pattern].kind != DeclKind::Class) continue;
        bool known = true;
        for (u32 i = 0; i < in.arg_count && known; ++i) known = !arg_is_dependent(s, s->targs.data[in.first_arg + i]);
        if (!known) continue;
        for (u32 member = p->decls.data[in.pattern].first_child; member != 0; member = p->decls.data[member].next) {
            const Decl& d = p->decls.data[member];
            if (d.kind != DeclKind::Function && d.kind != DeclKind::Var) continue;
            if (p->scopes.data[d.scope].owner != in.pattern) continue;
            if (sema_mangle(s, member, inst, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
        }
    }
    // The function templates' specializations that calls resolved to.
    for (u32 i = 0; i < s->body_insts.count; ++i) {
        Entity body = s->body_insts.data[i];
        const Inst& in = s->insts.data[body.inst];
        if (in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::FunctionTemplate) continue;
        if (sema_mangle(s, body.decl, body.inst, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

}  // namespace uc
