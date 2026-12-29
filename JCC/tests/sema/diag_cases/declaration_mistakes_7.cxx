// A member declared again outside its class without a body, and two conversion functions written alike.
struct A { void f(); A(); static int count; static void h(); };
void A::f(); // error
A::A(); // error
int A::count;
void A::h() {}
namespace N { void g(); }
void N::g();
template <class T> struct B { void f() {} };
template <> void B<int>::f();
template void B<char>::f();
struct C { friend void A::f(); };
struct Deduced { operator auto() { return 1; } operator auto() { return 2; } }; // error
