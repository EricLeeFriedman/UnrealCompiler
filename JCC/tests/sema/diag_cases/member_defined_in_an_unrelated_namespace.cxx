// A member is defined only in a namespace that encloses its class or namespace.
struct A { void f(); ~A(); static int x; struct B; };
namespace M { void f(); }
namespace N { void A::f() {} } // error
namespace N { A::~A() {} } // error
namespace N { int A::x = 1; } // error
namespace N { struct A::B {}; } // error
namespace N { void M::f() {} } // error
namespace P { struct C { void f(); void g(); template <class T> void h(); }; void i(); }
namespace P { void C::f() {} }
void P::C::g() {}
template <class T> void P::C::h() {}
namespace O { namespace Q { struct D { void f(); friend void P::i(); }; } void Q::D::f() {} }
namespace { struct E { void f(); }; }
void E::f() {}
extern "C++" { namespace P { struct F { void f(); }; void F::f() {} } }
