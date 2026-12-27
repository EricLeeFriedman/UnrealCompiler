// What clang 20 answers for __has_feature(x) and its relatives, as tables.
//
// The answers are clang's own: tools/pp/gen_feature_tables.py asks clang, with Unreal's flags,
// about every name the engine's headers ask about, and writes pp_features.inc. A name that is
// not in the tables is answered 0 and recorded in Pp::unknown_queries, which the comparison
// tools report, so a gap shows up instead of passing silently.
#include "pp/pp_internal.h"

namespace uc {

namespace {

struct Feature {
    const char* name;
    i64 value;
};

#include "pp/pp_features.inc"

bool find(const Feature* table, usize count, Str name, i64* value) {
    usize lo = 0;
    usize hi = count;
    while (lo < hi) {
        usize mid = lo + (hi - lo) / 2;
        Str entry = str_from_cstr(table[mid].name);
        u64 common = min_of(entry.len, name.len);
        int order = common == 0 ? 0 : std::memcmp(entry.data, name.data, common);
        if (order == 0) order = entry.len < name.len ? -1 : entry.len > name.len ? 1 : 0;
        if (order == 0) {
            *value = table[mid].value;
            return true;
        }
        if (order < 0) {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }
    return false;
}

template <usize N>
bool find(const Feature (&table)[N], Str name, i64* value) {
    return find(table, N, name, value);
}

Str without_underscores(Str name) {
    bool written = name.len > 4 && std::memcmp(name.data, "__", 2) == 0 && std::memcmp(name.data + name.len - 2, "__", 2) == 0;
    return written ? Str{name.data + 2, name.len - 4} : name;
}

// As find; "__packed__" asks what "packed" does, and "gnu::__packed__" and "__gnu__::packed" what "gnu::packed" does.
template <usize N>
bool find_name(const Feature (&table)[N], Str name, i64* value) {
    if (find(table, N, name, value)) return true;
    u64 colon = 0;
    while (colon < name.len && name.data[colon] != ':') ++colon;
    if (colon + 2 >= name.len) return find(table, N, without_underscores(name), value);
    char plain[128];  // plain-data-ok: filled below
    Str scope = without_underscores(Str{name.data, colon});
    Str last = without_underscores(Str{name.data + colon + 2, name.len - colon - 2});
    if (scope.len + 2 + last.len > sizeof(plain)) return false;
    std::memcpy(plain, scope.data, scope.len);
    std::memcpy(plain + scope.len, "::", 2);
    std::memcpy(plain + scope.len + 2, last.data, last.len);
    return find(table, N, Str{plain, scope.len + 2 + last.len}, value);
}

bool starts_with(Str name, const char* start) {
    const Str first = str_from_cstr(start);
    return name.len >= first.len && std::memcmp(name.data, first.data, first.len) == 0;
}

// The tables hold what C++ is told. An extension is whatever is a feature, and more. In C what is C++'s own is no feature, and what is
// C11's, only an extension in C++, is one.
bool find_feature(Str name, bool extension, bool lang_c, i64* value) {
    const Str plain = without_underscores(name);
    const bool of_cxx = starts_with(plain, "cxx_") || starts_with(plain, "has_") || starts_with(plain, "is_") || str_eq(plain, str_lit("underlying_type")) ||
                        str_eq(plain, str_lit("datasizeof")) || str_eq(plain, str_lit("modules"));
    if (lang_c && of_cxx && !(extension && (str_eq(plain, str_lit("cxx_binary_literals")) || str_eq(plain, str_lit("cxx_fixed_enum"))))) {
        *value = 0;
        return true;
    }
    if (extension || (lang_c && starts_with(plain, "c_"))) {
        if (find_name(kHasExtension, name, value)) return true;
    }
    return find_name(kHasFeature, name, value);
}

}  // namespace

bool pp_feature_lookup(u32 builtin, Str name, bool lang_c, i64* value) {
    *value = 0;
    switch (builtin) {
        case kPpName_has_feature: return find_feature(name, false, lang_c, value);
        case kPpName_has_extension: return find_feature(name, true, lang_c, value);
        case kPpName_has_builtin:
            // (In C the traits of C++ are none, and GNU C's own comparison of types is one.)
            if (lang_c && str_eq(name, str_lit("__builtin_types_compatible_p"))) return *value = 1, true;
            if (lang_c && !starts_with(name, "__is_target")) {
                static const char* const kOfCxx[] = {"__is_", "__has_", "__reference_", "__array_", "__make_", "__type_pack", "__underlying", "__remove_", "__add_", "__decay"};
                for (const char* of_cxx : kOfCxx) {
                    if (starts_with(name, of_cxx)) return true;
                }
            }
            return find(kHasBuiltin, name, value);
        case kPpName_has_constexpr_builtin: return find(kHasConstexprBuiltin, name, value);
        case kPpName_has_attribute: return find_name(kHasAttribute, name, value);
        case kPpName_has_cpp_attribute: return lang_c || find_name(kHasCppAttribute, name, value);
        case kPpName_has_c_attribute: return find_name(kHasCAttribute, name, value);
        case kPpName_has_declspec_attribute: return find(kHasDeclspecAttribute, name, value);
        case kPpName_has_warning: return find(kHasWarning, name, value);
        case kPpName_is_identifier: return find(kIsIdentifier, name, value);
        case kPpName_is_target_arch: return find(kIsTargetArch, name, value);
        case kPpName_is_target_vendor: return find(kIsTargetVendor, name, value);
        case kPpName_is_target_os: return find(kIsTargetOs, name, value);
        case kPpName_is_target_environment: return find(kIsTargetEnvironment, name, value);
        case kPpName_building_module: return true;  // modules are not built: always 0
        default: return false;
    }
}

}  // namespace uc
