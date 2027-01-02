// predefines: #define _MSVC_LANG 202002L
namespace N0 { enum class E { a }; using F = E; } using enum N0::F;
struct A1 {}; using enum A1; // error

template<class T> struct V0 { V0(T); }; V0(int) -> V0<long>; template<class T> V0(T*) -> V0<T>;
namespace N2 { template<class T> struct V { V(T); }; V(int) -> V<long>; }
struct O3 { template<class T> struct I { I(T); }; I(int) -> I<long>; };
namespace N4 { template<class T> struct V { V(T); }; } N4::V(int) -> N4::V<long>; // error

using U5 = auto (*)() -> int; using U6 = auto() -> int;
using U7 = auto(); // error

struct A8 { int y; int& r; static int& s; }; int A8::* p8 = &A8::y; int* q8 = &A8::s;
void f9() { auto q = &A8::r; } // error
struct A10 { int& r; A10(int& x) : r(x) { int* w = &r; int* v = &this->r; } };

typedef unsigned char U11; enum E11 : U11 { a11 }; typedef bool B11; enum E12 : B11 { d12 };
typedef float F13; enum E13 : F13 {}; // error

struct A14 { void f() const; }; void g14(void (A14::*p)() const);
using F15 = int(int); void g15(F15 f, int (&r)(int));
using F16 = int() const; void g16(F16 f); // error
void g17(int f() const); // error

struct S18 { ~S18(); S18(const S18&); };
struct S19 { ~S19(this S19&); }; // error
