namespace N { int a; }
using a;  // error
namespace M { using Bar; }  // error
struct C { using A; };  // error
template <class T> struct D { using x; };  // error
void g() { using f; }  // error
using N::a;
struct B { int v; B(int); };
struct E : B { using B::B; using B::v; };
template <class T> struct F : T { using T::T; using typename T::type; using T::x; };
