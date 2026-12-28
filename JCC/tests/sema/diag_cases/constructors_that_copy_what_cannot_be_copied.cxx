// A constructor whose parameter is an object of a class that cannot be copied, given an lvalue of it: directly, for an argument, in a cast and in a return.
struct A { A(); A(A&&); };
struct T { T(); T(T&&); T(A); };
void f(T&&); void g(T);
A& la();
void z1() { f(la()); } // error
void z2() { g(la()); } // error
void z3() { T t = la(); } // error
void z4() { T u(la()); } // error
void z5() { T u{la()}; } // error
T z7() { return la(); } // error
void z8() { f({la()}); } // error
void z9() { static_cast<T>(la()); } // error
struct D { D(); D(D&&); template<class X> D(X); };
void h(D&&); void k(D);
void y1() { h(la()); } // error
void y2() { k(la()); } // error
void y3() { D t = la(); } // error
void y4() { D t(la()); } // error
void y5() { (D)la(); } // error
struct A2 : A { A2(); };
A2& la2(); const A& ca(); struct M { A a; T t; M(A& x) : a(), t(x) {} M(A& x, int) : t{x} {} }; // error
T w1(A a) { return a; }
T w2(A&& a) { return a; }
T w3() { static A a; return a; } // error
void w5() { T t(ca()); } // error
void w6(A a) { T t((A&&)a); f((A&&)a); g(A()); }
T gt(la()); T gu = la(); T gv{la()}; // error
void w7() { new T(la()); T a[2] = {la(), la()}; struct Q { T t; } q{la()}; } // error
struct F { template<class X> F(X x, int); }; void w8() { F x(la(), 1); F y{(A&&)la(), 2}; F(la(), 2); } // error
template<class Q> struct G { G(Q); }; void w9() { G<A> g1(la()); G<A> g2 = la(); G<int> g3(3); } // error
struct N { N(); N(N&&); N(N&, int = 0); }; struct O { O(N); }; N& ln(); void w10() { O o(ln()); O p = ln(); }
struct R { R(); R(R&&); operator T(); }; R& lr(); void w11() { T t = lr(); f(lr()); }
