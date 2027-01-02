namespace N { struct A {}; } using N::A; struct A {}; // error
namespace M { struct B; } using M::B; struct B {};
namespace O { struct C {}; } using O::C; int C;
namespace P { void f(); } using P::f; void f(int);
template<int> struct {}; // error
template void operator+; // error
