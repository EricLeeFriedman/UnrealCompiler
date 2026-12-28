[[noreturn]] int a; // error
[[noreturn]] void f();
void f();
void g();
[[noreturn]] void g(); // error
[[noreturn]] void (*pf)(); // error
struct [[noreturn]] S0 {}; // error
void params([[noreturn]] int x); // error
struct M { void m(); [[noreturn]] static void s(); };
[[noreturn]] void M::m() { for (;;) {} } // error
__attribute__((noreturn)) void (*gp)();

void outside() {
    [[fallthrough]]; // error
}
void decl() {
    [[fallthrough]] int x = 0; // error
}
void inside(int i) {
    switch (i) {
        case 1: [[fallthrough]];
        case 2: if (i) { [[fallthrough]]; }
        default: break;
    }
}

alignas(1) int small; // error
struct D { double d; };
alignas(4) D lowered; // error
alignas(16) D raised;
struct alignas(2) Narrow { int x; }; // error
alignas(4) int enough;
typedef __attribute__((aligned(1))) int U;
alignas(2) U through_typedef;
__attribute__((aligned(1))) int gnu_low;

void likely(int i) {
    if (i) [[likely]] [[unlikely]] {} // error
}

struct __declspec(dllimport) Imported { static int m; void f(); static inline int n = 1; };
int Imported::m; // error
void Imported::f() {}
struct __declspec(dllexport) Exported { static int m; };
int Exported::m;

void local() {
    struct __declspec(dllexport) L {}; // error
}
namespace {
struct __declspec(dllexport) Hidden {}; // error
}
struct Outer { struct __declspec(dllexport) Inner {}; };
void a_name(int fallthrough) {
    while (--fallthrough);
    if (fallthrough) ;
    __attribute__((fallthrough)); // error
}

namespace N { void away(); }
[[noreturn]] void N::away() { for (;;) {} } // error
template<class T> void late();
template<class T> [[noreturn]] void late() { for (;;) {} } // error
struct Befriends { friend void befriended(); };
[[noreturn]] void befriended(); // error
enum [[noreturn]] En0 { en0 }; // error
enum alignas(8) En1 { en1 }; // error
void aligned_parameter(alignas(16) int x); // error
struct Bits { alignas(8) int x : 3; }; // error
void after_fallthrough(int i) {
    switch (i) {
        case 1: [[fallthrough]]; // error
            i++;
        case 2: [[fallthrough]];
        case 3: { [[fallthrough]]; }
        default: break;
    }
}
auto in_lambda = [] { [[fallthrough]]; }; // error
