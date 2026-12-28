struct A {};
struct A::B {};                                   // error
namespace N {}
struct N::S {};                                   // error
struct C { const C(); };                          // error
struct V { volatile ~V(); };                      // error
struct R { struct Y { ~Y(); }; Y::~Y() {} };      // error
struct R2 { struct Y { void f(); }; void Y::f() {} };   // error
template <class> struct Z { struct Z {}; };       // error
struct D { typedef int T; struct U {}; enum E { e1 }; int m; };
int dot_type(D d) { return d.T; }                 // error
int arrow_type(D* p) { return p->U + 0; }         // error
int fine(D d, D* p) { return d.m + d.e1 + p->D::m + d.E::e1; }
namespace ns {}
template <class T> using namespace ns;            // error
namespace ns2 { struct Q; }
template <class T> using ns2::Q;                  // error
template <class T> using X = T;
template <class T> using Y [[maybe_unused]] = T;
struct K { struct L; };
struct K::L {};
template <class T> struct T1 { struct U; };
template <class T> struct T1<T>::U {};
struct E { constexpr E(); explicit E(int); inline ~E(); };
struct F { void F::g(); };
struct P { template <class U> explicit(sizeof(const U) > 1) P(U); };
struct Base2 { ~Base2(); };
void destroys(Base2* p) { p->Base2::~Base2(); p->~Base2(); }
struct Through { struct X { struct Y; }; }; struct Via : Through {}; struct Via::X::Y {};
struct Again { Again(); }; void direct(Again* a) { a->Again::Again(); }
