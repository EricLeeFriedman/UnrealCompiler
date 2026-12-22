// ucc-objrun's stand-in for what C++ asks of the Windows runtime besides unwinding: dynamic_cast and
// typeid (from the RTTI tables the compiler writes), the names of types, arrays whose elements' constructors
// may throw, and the exceptions the runtime itself throws (std::bad_alloc, std::bad_cast, std::bad_typeid).
#include "objrun.h"

#if UC_OBJRUN_SUPPORTED

#include <cstdio>
#include <cstdlib>
#include <cstring>

using namespace uc;

namespace {

u64 g_image;

template <class T>
const T* at_rva(u64 base, u32 rva) { return reinterpret_cast<const T*>(base + rva); }

// A TypeDescriptor: two pointers, then the decorated name, with a '.' before it.
struct TypeDescriptor {
    u64 vtable;
    char* undecorated;
    char name[8];  // (as long as it needs to be)
};
UC_ASSERT_PLAIN_DATA(TypeDescriptor);

// ---- the names of types ---------------------------------------------------------------------------------

struct NameReader {
    const char* p;
    char* out;
    u64 size, used;
    bool failed;
};
UC_ASSERT_PLAIN_DATA(NameReader);

void put(NameReader* r, const char* text, u64 n) {
    if (r->used + n + 1 > r->size) {
        r->failed = true;
        return;
    }
    memcpy(r->out + r->used, text, n);
    r->used += n;
    r->out[r->used] = 0;
}
void put(NameReader* r, const char* text) { put(r, text, strlen(text)); }

// "Inner@Outer@@" as "Outer::Inner".
void read_scoped_name(NameReader* r) {
    const char* parts[16] = {};
    u64 lengths[16] = {};
    u32 count = 0;
    while (*r->p != '@') {
        const char* end = strchr(r->p, '@');
        if (!end || count == 16 || (*r->p >= '0' && *r->p <= '9')) {
            r->failed = true;
            return;
        }
        parts[count] = r->p;
        lengths[count] = static_cast<u64>(end - r->p);
        if (r->p[0] == '?') {
            if (r->p[1] != 'A') {
                r->failed = true;
                return;
            }
            parts[count] = "`anonymous namespace'";
            lengths[count] = strlen(parts[count]);
        }
        count++;
        r->p = end + 1;
    }
    r->p++;
    while (count--) {
        put(r, parts[count], lengths[count]);
        if (count) put(r, "::");
    }
}

void read_type(NameReader* r) {
    static const char* const simple[26] = {nullptr, nullptr, "signed char", "char", "unsigned char", "short", "unsigned short", "int", "unsigned int", "long",
                                           "unsigned long", nullptr, "float", "double", "long double", nullptr, nullptr, nullptr, nullptr, nullptr, nullptr, nullptr, nullptr, "void", nullptr, nullptr};
    char c = *r->p++;
    if (c >= 'A' && c <= 'Z' && simple[c - 'A']) {
        put(r, simple[c - 'A']);
    } else if (c == '_') {
        char d = *r->p++;
        const char* name = d == 'J' ? "__int64" : d == 'K' ? "unsigned __int64" : d == 'N' ? "bool" : d == 'W' ? "wchar_t" : d == 'S' ? "char16_t" : d == 'U' ? "char32_t" : d == 'Q' ? "char8_t" : nullptr;
        if (name) put(r, name); else r->failed = true;
    } else if (c == 'U' || c == 'V' || c == 'T') {
        put(r, c == 'U' ? "struct " : c == 'V' ? "class " : "union ");
        read_scoped_name(r);
    } else if (c == 'W' && *r->p == '4') {
        r->p++;
        put(r, "enum ");
        read_scoped_name(r);
    } else if (c == 'P' && *r->p == 'E' && r->p[1] >= 'A' && r->p[1] <= 'D') {
        static const char* const qualifiers[4] = {"", " const", " volatile", " const volatile"};
        const char* qualifier = qualifiers[r->p[1] - 'A'];
        r->p += 2;
        read_type(r);
        put(r, qualifier);
        put(r, " * __ptr64");
    } else {
        r->failed = true;
    }
}

// The name std::type_info::name() gives. One we cannot spell out (a template's, a function's) stays decorated.
void undecorate(const char* decorated, char* out, u64 out_size) {
    NameReader r = {};
    r.p = decorated + (*decorated == '.' ? 1 : 0);
    r.out = out;
    r.size = out_size;
    out[0] = 0;
    // (A class or an enum has "?A" before it: no qualifiers.)
    if (r.p[0] == '?' && r.p[1] == 'A') r.p += 2;
    read_type(&r);
    if (r.failed || *r.p) snprintf(out, out_size, "%s", decorated);
}

// ---- RTTI -----------------------------------------------------------------------------------------------

struct CompleteObjectLocator {
    u32 signature;           // 1: the addresses below are from the image's start
    u32 offset;              // of this vtable's pointer in the object
    u32 constructor_offset;  // where the displacement for an object under construction is, before the subobject
    u32 type, hierarchy, self;
};
struct ClassHierarchy {
    u32 signature, attributes, base_count, bases;
};
struct BaseClass {
    u32 type;
    u32 contained;  // how many of the entries after it are its own bases
    i32 member_displacement, vbtable_displacement, vbase_displacement;
    u32 attributes;
    u32 hierarchy;
};
constexpr u32 BASE_NOT_VISIBLE = 1, BASE_AMBIGUOUS = 2;

struct CompleteObject {
    const CompleteObjectLocator* locator;
    u64 image;
    u64 address;
    const u32* bases;
    u32 base_count;
};
UC_ASSERT_PLAIN_DATA(CompleteObject);

void complete_object(CompleteObject* o, u64 subobject) {
    const u64* vtable = *reinterpret_cast<const u64* const*>(subobject);
    o->locator = reinterpret_cast<const CompleteObjectLocator*>(vtable[-1]);
    o->image = reinterpret_cast<u64>(o->locator) - o->locator->self;
    o->address = subobject - o->locator->offset;
    if (o->locator->constructor_offset) o->address -= static_cast<u64>(static_cast<i64>(*reinterpret_cast<const i32*>(subobject - o->locator->constructor_offset)));
    const ClassHierarchy* hierarchy = at_rva<ClassHierarchy>(o->image, o->locator->hierarchy);
    o->base_count = hierarchy->base_count;
    o->bases = at_rva<u32>(o->image, hierarchy->bases);
}

u64 base_address(const CompleteObject* o, const BaseClass* b) {
    u64 r = o->address + static_cast<u64>(static_cast<i64>(b->member_displacement));
    if (b->vbtable_displacement >= 0) {
        u64 at = o->address + static_cast<u64>(static_cast<i64>(b->vbtable_displacement));
        i32 displacement = *reinterpret_cast<const i32*>(*reinterpret_cast<const u64*>(at) + static_cast<u64>(static_cast<i64>(b->vbase_displacement)));
        r += static_cast<u64>(static_cast<i64>(b->vbtable_displacement) + displacement);
    }
    return r;
}

bool same_type(const CompleteObject* o, u32 type, const TypeDescriptor* d) {
    const TypeDescriptor* t = at_rva<TypeDescriptor>(o->image, type);
    return t == d || strcmp(t->name, d->name) == 0;
}

// (`vtable_at` is where the subobject's vtable pointer is.)
u64 dynamic_cast_to(u64 vtable_at, u64 subobject, const TypeDescriptor* from, const TypeDescriptor* to) {
    CompleteObject o = {};
    complete_object(&o, vtable_at);
    const auto base = [&](u32 i) { return at_rva<BaseClass>(o.image, o.bases[i]); };
    // Down: an object of the target type that has this subobject as a public base, if there is one.
    u64 found = 0;
    bool from_visible = false;
    for (u32 t = 0; t < o.base_count; t++) {
        const BaseClass* target = base(t);
        bool is_target = same_type(&o, target->type, to);
        const u32* own = nullptr;  // the target's own list of bases, whose attributes are as seen from it
        if (is_target) own = at_rva<u32>(o.image, at_rva<ClassHierarchy>(o.image, target->hierarchy)->bases);
        for (u32 i = t; is_target && i <= t + target->contained && i < o.base_count; i++) {
            if (!same_type(&o, base(i)->type, from) || base_address(&o, base(i)) != subobject) continue;
            if (at_rva<BaseClass>(o.image, own[i - t])->attributes & BASE_NOT_VISIBLE) continue;
            u64 address = base_address(&o, target);
            if (found && found != address) return 0;
            found = address;
        }
        from_visible |= same_type(&o, target->type, from) && base_address(&o, target) == subobject && !(target->attributes & BASE_NOT_VISIBLE);
    }
    if (found || !from_visible) return found;
    // Across: the complete object's one public base of the target type.
    for (u32 t = 0; t < o.base_count; t++) {
        const BaseClass* target = base(t);
        if (same_type(&o, target->type, to) && !(target->attributes & (BASE_NOT_VISIBLE | BASE_AMBIGUOUS))) return base_address(&o, target);
    }
    return 0;
}

// ---- the exceptions the runtime throws -----------------------------------------------------------------

// std::exception as the Windows runtime lays it out; the classes derived from it here add nothing.
struct StdException {
    u64 vtable;
    char* what;
    bool owned;  // `what` is its own copy, to be freed
};
UC_ASSERT_PLAIN_DATA(StdException);

UC_MS void rt_std_exception_copy(const char* const* from, char** to) {
    // (__std_exception_data: the text and whether it is owned.)
    const bool owned = *reinterpret_cast<const bool*>(from + 1);
    to[0] = owned && *from ? strdup(*from) : const_cast<char*>(*from);
    *reinterpret_cast<bool*>(to + 1) = owned && *from;
}
UC_MS void rt_std_exception_destroy(char** data) {
    if (*reinterpret_cast<bool*>(data + 1)) free(data[0]);
    data[0] = nullptr;
    *reinterpret_cast<bool*>(data + 1) = false;
}
UC_MS const char* rt_exception_what(const StdException* e) { return e->what ? e->what : "Unknown exception"; }
UC_MS StdException* rt_exception_delete(StdException* e, u32 flags) {
    rt_std_exception_destroy(&e->what);
    if (flags & 1) free(e);
    return e;
}
UC_MS void rt_exception_destroy(StdException* e) { rt_std_exception_destroy(&e->what); }

enum StdClass : u32 { STD_EXCEPTION = 0, STD_BAD_ALLOC, STD_BAD_CAST, STD_BAD_TYPEID, STD_CLASS_COUNT };

// The tables a compiler would write for these classes. They are in the image because they name each other by
// their distance from its start.
struct StdTables {
    u8 types[STD_CLASS_COUNT][48];  // TypeDescriptors
    u32 bases[STD_CLASS_COUNT][7];
    u32 base_lists[STD_CLASS_COUNT][2];
    u32 hierarchies[STD_CLASS_COUNT][4];
    u32 locators[STD_CLASS_COUNT][6];
    u64 vtables[STD_CLASS_COUNT][3];  // the locator, the destructor, what()
    u32 catchable[STD_CLASS_COUNT][7];
    u32 catchable_lists[STD_CLASS_COUNT][3];
    u32 throw_infos[STD_CLASS_COUNT][4];
    u32 code[3][8];  // jumps to the functions above
};
UC_ASSERT_PLAIN_DATA(StdTables);
static_assert(sizeof(StdTables) <= CXX_DATA_SIZE);
StdTables* g_std;

u32 rva_of(const void* p) { return static_cast<u32>(reinterpret_cast<u64>(p) - g_image); }

[[noreturn]] void throw_std(StdClass c, const char* what) {
    StdException e = {reinterpret_cast<u64>(&g_std->vtables[c][1]), const_cast<char*>(what), false};
    // (It is destroyed when its last catch ends, while this frame is still there.)
    rt_throw_here(reinterpret_cast<u64>(&e), reinterpret_cast<u64>(g_std->throw_infos[c]));
}

UC_MS void* rt_dynamic_cast(u64 subobject, i32 vtable_offset, const TypeDescriptor* from, const TypeDescriptor* to, int reference) {
    if (!subobject) return nullptr;
    // (A class whose only vtable pointer is a virtual base's is asked about by that pointer, `vtable_offset` into it.)
    u64 result = dynamic_cast_to(subobject, subobject - static_cast<u64>(static_cast<i64>(vtable_offset)), from, to);
    if (!result && reference) throw_std(STD_BAD_CAST, "Bad dynamic_cast!");
    return reinterpret_cast<void*>(result);
}
UC_MS void* rt_cast_to_void(u64 subobject) {
    if (!subobject) return nullptr;
    CompleteObject o = {};
    complete_object(&o, subobject);
    return reinterpret_cast<void*>(o.address);
}
UC_MS const void* rt_typeid(u64 subobject) {
    if (!subobject) throw_std(STD_BAD_TYPEID, "Attempted a typeid of nullptr pointer!");
    CompleteObject o = {};
    complete_object(&o, subobject);
    return at_rva<TypeDescriptor>(o.image, o.locator->type);
}

// std::type_info's members, given its data: the undecorated name's cache, then the decorated name.
struct TypeInfoData {
    char* undecorated;
    char decorated[8];
};
UC_MS const char* rt_type_info_name(TypeInfoData* data, void*) {
    if (!data->undecorated) {
        char name[1024] = {};
        undecorate(data->decorated, name, sizeof(name));
        data->undecorated = strdup(name);
    }
    return data->undecorated;
}
UC_MS int rt_type_info_compare(const TypeInfoData* a, const TypeInfoData* b) { return a == b ? 0 : strcmp(a->decorated + 1, b->decorated + 1); }
UC_MS u64 rt_type_info_hash(const TypeInfoData* data) {
    u64 h = 14695981039346656037ull;
    for (const char* p = data->decorated + 1; *p; p++) h = (h ^ static_cast<u8>(*p)) * 1099511628211ull;
    return h ^ (h >> 32);
}
UC_MS void rt_type_info_destroy_list(void*) {}

// The same as members of type_info, which a header may only declare. (Its data follows its vtable pointer.)
struct TypeInfo {
    u64 vtable;
    TypeInfoData data;
};
UC_MS bool rt_type_info_equal(const TypeInfo* a, const TypeInfo* b) { return rt_type_info_compare(&a->data, &b->data) == 0; }
UC_MS bool rt_type_info_unequal(const TypeInfo* a, const TypeInfo* b) { return rt_type_info_compare(&a->data, &b->data) != 0; }
UC_MS bool rt_type_info_before(const TypeInfo* a, const TypeInfo* b) { return rt_type_info_compare(&a->data, &b->data) < 0; }
UC_MS const char* rt_type_info_name_member(TypeInfo* t) { return rt_type_info_name(&t->data, nullptr); }
UC_MS const char* rt_type_info_raw_name(const TypeInfo* t) { return t->data.decorated; }
UC_MS u64 rt_type_info_hash_code(const TypeInfo* t) { return rt_type_info_hash(&t->data); }
UC_MS void rt_type_info_destructor(TypeInfo*) {}

// ---- arrays --------------------------------------------------------------------------------------------

using MsMember = UC_MS void (*)(u64 object);
using MsCopy = UC_MS void (*)(u64 object, u64 from);

// Unwound, an array being built (or destroyed) has the elements that are left destroyed, the last first.
// data: the array, the size of an element, how many there are, the destructor.
void destroy_elements(const Crossing* c, const ExceptionRecord*) {
    Crossing inner = {};
    inner.context = c->context;
    inner.no_cxx_exceptions = true;
    crossing_link(&inner);
    for (u64 i = c->data[2]; i-- > 0;) reinterpret_cast<MsMember>(c->data[3])(c->data[0] + i * c->data[1]);
    crossing_end(&inner);
}

void array_begin(Crossing* c, u64 array, u64 size, MsMember destructor) {
    crossing_begin(c);
    c->on_unwind = destroy_elements;
    c->data[0] = array;
    c->data[1] = size;
    c->data[3] = reinterpret_cast<u64>(destructor);
}

UC_MS void rt_array_construct(u64 array, u64 size, u64 count, MsMember constructor, MsMember destructor) {
    Crossing crossing = {};
    array_begin(&crossing, array, size, destructor);
    volatile u64* built = &crossing.data[2];
    for (u64 i = 0; i < count; i++) {
        constructor(array + i * size);
        *built = i + 1;
    }
    crossing_end(&crossing);
}
UC_MS void rt_array_copy(u64 array, u64 from, u64 size, u64 count, MsCopy constructor, MsMember destructor) {
    Crossing crossing = {};
    array_begin(&crossing, array, size, destructor);
    volatile u64* built = &crossing.data[2];
    for (u64 i = 0; i < count; i++) {
        constructor(array + i * size, from + i * size);
        *built = i + 1;
    }
    crossing_end(&crossing);
}
UC_MS void rt_array_destroy(u64 array, u64 size, u64 count, MsMember destructor) {
    Crossing crossing = {};
    array_begin(&crossing, array, size, destructor);
    volatile u64* left = &crossing.data[2];
    for (u64 i = count; i-- > 0;) {
        *left = i;
        destructor(array + i * size);
    }
    crossing_end(&crossing);
}

#define UC_F(name, function) {name, reinterpret_cast<void*>(function), RT_FUNCTION, 0, nullptr}
const RtSymbol g_symbols[] = {
    UC_F("__RTDynamicCast", rt_dynamic_cast), UC_F("__RTCastToVoid", rt_cast_to_void), UC_F("__RTtypeid", rt_typeid),
    UC_F("__std_type_info_name", rt_type_info_name), UC_F("__std_type_info_compare", rt_type_info_compare),
    UC_F("__std_type_info_hash", rt_type_info_hash), UC_F("__std_type_info_destroy_list", rt_type_info_destroy_list),
    UC_F("??8type_info@@QEBA_NAEBV0@@Z", rt_type_info_equal), UC_F("??9type_info@@QEBA_NAEBV0@@Z", rt_type_info_unequal),
    UC_F("?before@type_info@@QEBA_NAEBV1@@Z", rt_type_info_before), UC_F("?name@type_info@@QEBAPEBDXZ", rt_type_info_name_member),
    UC_F("?raw_name@type_info@@QEBAPEBDXZ", rt_type_info_raw_name), UC_F("?hash_code@type_info@@QEBA_KXZ", rt_type_info_hash_code),
    UC_F("??1type_info@@UEAA@XZ", rt_type_info_destructor),
    UC_F("__std_exception_copy", rt_std_exception_copy), UC_F("__std_exception_destroy", rt_std_exception_destroy),
    UC_F("??_L@YAXPEAX_K1P6AX0@Z2@Z", rt_array_construct), UC_F("__ehvec_ctor", rt_array_construct),
    UC_F("??_M@YAXPEAX_K1P6AX0@Z@Z", rt_array_destroy), UC_F("__ehvec_dtor", rt_array_destroy),
    UC_F("??__C@YAXPEAX0_K1P6AX00@ZP6AX0@Z@Z", rt_array_copy), UC_F("__ehvec_copy_ctor", rt_array_copy),
};

}  // namespace

namespace uc {

const RtSymbol* rt_cxx_symbols(u32* count) {
    *count = sizeof(g_symbols) / sizeof(g_symbols[0]);
    return g_symbols;
}

void rt_throw_bad_alloc() { throw_std(STD_BAD_ALLOC, "bad allocation"); }

void rt_thrown_type_name(const ExceptionRecord* record, char* out, u64 out_size) {
    // (The first of the types it can be caught as is its own.)
    u64 image = record->parameters[3];
    const u32* info = reinterpret_cast<const u32*>(record->parameters[2]);
    if (!info) {
        snprintf(out, out_size, "of no type");
        return;
    }
    const u32* types = at_rva<u32>(image, info[3]);
    undecorate(at_rva<TypeDescriptor>(image, at_rva<u32>(image, types[1])[1])->name, out, out_size);
}

void rt_cxx_init(const RtStart& start) {
    static const char* const names[STD_CLASS_COUNT] = {".?AVexception@std@@", ".?AVbad_alloc@std@@", ".?AVbad_cast@std@@", ".?AVbad_typeid@std@@"};
    g_image = start.image;
    g_std = reinterpret_cast<StdTables*>(start.cxx_data);
    void* functions[3] = {reinterpret_cast<void*>(rt_exception_delete), reinterpret_cast<void*>(rt_exception_what), reinterpret_cast<void*>(rt_exception_destroy)};
    for (u32 i = 0; i < 3; i++) {
        const u32 jump = 0x25FF;  // jmp [rip+0], and the address
        memcpy(g_std->code[i], &jump, 4);
        memcpy(reinterpret_cast<u8*>(g_std->code[i]) + 6, &functions[i], 8);
    }
    for (u32 c = 0; c < STD_CLASS_COUNT; c++) {
        // Each class, and its base std::exception when it is not that itself.
        const u32 count = c ? 2 : 1;
        const u32 line[2] = {c, STD_EXCEPTION};
        snprintf(reinterpret_cast<char*>(g_std->types[c]) + 16, 32, "%s", names[c]);
        const u32 base[7] = {rva_of(g_std->types[c]), count - 1, 0, ~0u, 0, 0x40, rva_of(g_std->hierarchies[c])};
        memcpy(g_std->bases[c], base, sizeof(base));
        const u32 hierarchy[4] = {0, 0, count, rva_of(g_std->base_lists[c])};
        memcpy(g_std->hierarchies[c], hierarchy, sizeof(hierarchy));
        const u32 locator[6] = {1, 0, 0, rva_of(g_std->types[c]), rva_of(g_std->hierarchies[c]), rva_of(g_std->locators[c])};
        memcpy(g_std->locators[c], locator, sizeof(locator));
        const u64 vtable[3] = {reinterpret_cast<u64>(g_std->locators[c]), reinterpret_cast<u64>(g_std->code[0]), reinterpret_cast<u64>(g_std->code[1])};
        memcpy(g_std->vtables[c], vtable, sizeof(vtable));
        // (No copy function: the text is a constant, so the bytes are a copy.)
        const u32 catchable[7] = {c == STD_BAD_ALLOC ? 16u : 0u, rva_of(g_std->types[c]), 0, ~0u, 0, sizeof(StdException), 0};
        memcpy(g_std->catchable[c], catchable, sizeof(catchable));
        g_std->catchable_lists[c][0] = count;
        for (u32 i = 0; i < count; i++) {
            g_std->base_lists[c][i] = rva_of(g_std->bases[line[i]]);
            g_std->catchable_lists[c][1 + i] = rva_of(g_std->catchable[line[i]]);
        }
        const u32 info[4] = {0, rva_of(g_std->code[2]), 0, rva_of(g_std->catchable_lists[c])};
        memcpy(g_std->throw_infos[c], info, sizeof(info));
    }
}

}  // namespace uc

#endif
