// flags: -Wignored-attributes
int a __attribute__((standalone_debug)); // error
void __attribute__((standalone_debug)) b(); // error
struct __attribute__((standalone_debug)) Kept {};
struct [[clang::xray_always_instrument]] Traced { int x; }; // error
namespace [[nodiscard]] N {} // error
namespace [[maybe_unused]] M {} // error
namespace [[deprecated]] D {}
void __attribute__((artificial)) not_inline(void) {} // error
inline void __attribute__((artificial)) is_inline(void) {}
void returns_nothing() __attribute__((malloc)); // error
int returns_int() __attribute__((malloc)); // error
void* returns_pointer() __attribute__((malloc));
void no_pointer(int x) __attribute__((nonnull())); // error
void a_pointer(int* x) __attribute__((nonnull()));
using Ptr = int*;
void a_named_pointer(Ptr x) __attribute__((nonnull()));
void an_index(int* x) __attribute__((nonnull(1)));
typedef void (*t3)(void) __attribute__((returns_twice)); // error
void on_a_parameter(int p __attribute__((nodebug))) {} // error
int on_a_global __attribute__((nodebug));
void not_a_pointer(int __attribute__((noescape)) x); // error
void escapes(int* __attribute__((noescape)) x, int& __attribute__((noescape)) y);
extern char only_declared[] __attribute__((used)); // error
extern int defined_here __attribute__((used)) = 1;
int defined_too __attribute__((used));
struct [[nodiscard]] Result { int x; };
[[nodiscard]] int function_keeps_it();
struct [[nodiscard]] Inline { int x; } of_a_class;
void g() {
    int __attribute__((warn_unused)) j = 0; // error
    [[maybe_unused]] int k = 0;
}
template <class T> struct Holder {
    [[nodiscard]] T value;
};
struct __attribute__((warn_unused)) Unused {};
#define MARKED(x) __attribute__((x))
#define NO_NULLS __attribute__((nonnull))
MARKED(nonnull) void of_a_macro(int x);
NO_NULLS void of_another_macro(int x);
MARKED(artificial) __forceinline void forced_inline(void) {}
int& by_reference() __attribute__((malloc)); // error
auto deduced() __attribute__((malloc)) { return (int*)0; } // error
struct Members {
    static int only_declared __attribute__((used)); // error
    void declared() __attribute__((artificial)); // error
    inline void written_inline() __attribute__((artificial));
};
extern "C" int linked __attribute__((used)); // error
[[nodiscard]] void nothing_to_use(); // error
__attribute__((warn_unused_result)) void nothing_either(); // error
__attribute__((packed)) struct Before { int x; }; // error
__attribute__((aligned(4))) struct BeforeToo { int x; }; // error
__attribute__((aligned(4))) struct Variables { int x; } aligned_variable;
__attribute__((packed)) struct PackedVariables { int x; } packed_variable; // error
struct __attribute__((packed)) After { int x; };
#define PACKED __attribute__((packed))
PACKED struct FromAMacro { int x; }; // error
struct Built {
    [[nodiscard]] Built();
    [[nodiscard]] explicit Built(int x) {}
};
struct Converts {
    [[nodiscard]] explicit operator bool() const { return true; }
    [[nodiscard]] operator int*() const;
};
