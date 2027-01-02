// "B::B* p;": the qualified name is the constructor. "struct B::B" and "N::N" of a namespace are types.
struct B { int i; B(); B::B* p; }; // error
B::B* q; // error
struct D : B { B::B* r; }; // error
void f() { B::B* p; } // error
void g() { struct B::B x; D::B* y; }
B::B() {}
namespace N { struct N { N(); }; }
N::N n;
N::N::N() {}
struct E { friend B::B(); };
