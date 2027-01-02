// predefines: #define _MSVC_LANG 201703L
void f1(); enum E1 { a1 = f1 }; // error
void f2(); struct S2 { int x : f2; }; // error
constexpr int f3() { return 1; } enum { a3 = f3() }; struct S3 { int x : f3(); };

struct B4 { B4() = default; }; struct D4 : B4 { constexpr D4() {} };
struct A5 {}; struct B5 : virtual A5 { constexpr B5() {} }; // error
struct A6 {}; struct B6 : virtual A6 { B6() {} ~B6() {} };
constexpr int r0 () { return 1; }
constexpr void r1 () {}
constexpr int r2 (int i) { switch (i) { default: return 1; } }
constexpr int r3 () {} // error
struct V0 { virtual int f() { return 1; } };
struct V1 { constexpr V1() {} constexpr virtual int f() { return 1; } }; // error

namespace [[deprecated]] N0 {}
namespace N1 __attribute__((visibility("default"))) {}
namespace alignas(8) N2 {} // error
namespace N3 [[]] {} // (refused since clang 19, which we do not say)
void l0() { auto m = [] [[]] () mutable {}; auto n = []() mutable noexcept [[]] {}; auto o = []() __attribute__((noinline)) mutable {}; }
void l1() { auto m = []() [[]] mutable {}; } // error
struct alignas(8) Q0 {}; alignas(8) struct Q1 {} q1; [[maybe_unused]] struct Q2 {} q2;
struct O { alignas(8) struct Q3 {}; };
[[deprecated]] struct Q4 {}; // error
alignas(8) union Q5 { int a; }; // error

template<class... T> struct P0 { void f(); }; template<class... T> void P0<T...>::f() {}
template<class... T> struct P1 { void f(); }; template<class... T> void P1<T>::f() {} // error
template<class... T> struct C0 : T... { C0(T... t) : T(static_cast<T&&>(t))... {} int n; };
template<class... T> void p2(void (*...fs)(T)) {}
template<class T> struct H {}; template<class... T> void p3(H<T>, H<T>) {} // error
void b(int, int); struct A7 {}; template<class... Args> struct F : A7 { F(Args&&... args) : A7(args) {} }; // error
template<bool... B> struct X0 { constexpr explicit((B && ...)) X0() {} };
template<bool... B> struct X1 { constexpr explicit(B) X1() {} }; // error
