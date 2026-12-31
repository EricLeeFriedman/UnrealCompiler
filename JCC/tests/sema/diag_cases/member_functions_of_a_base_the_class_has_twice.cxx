// A member function of a base that the object's class has more than once, and does not itself name as a base: brought in by using-declarations,
// so its name is told, but not of which of the bases the object is to be. One the class itself names is taken, as cl does.
struct A { int g(int) { return 1; } int h() { return 2; } static int s() { return 3; } int operator()(int) { return 4; } int m; operator int() { return 5; } int operator+(int) { return 6; } };
struct D0 : A { using A::g; }; struct D1 : A, D0 { using D0::g; using D0::h; using D0::s; using A::operator(); using A::operator int; using A::operator+; }; struct D2 : D1 { using D1::g; };
template<class T> struct B { int k(T) { return 1; } template<class U> int l(U) { return 2; } static int st() { return 0; } };
template<class T> struct B<T*> { int k(int) { return 1; } };
struct E0 : B<int> {}; struct E1 : B<int>, E0 { using B<int>::k; using B<int>::l; using B<int>::st; }; struct E2 : E1 {};
struct F0 : B<int*> {}; struct F1 : B<int*>, F0 { using B<int*>::k; }; struct F2 : F1 {};
struct V0 : virtual A {}; struct V1 : virtual A, V0 {}; struct V2 : V1 {};
void a1() { D1 d; d.g(1); d.h(); d.s(); d(1); int k = d; d + 1; d.A::g(1); }
void a2() { D2 e; e.g(1); }  // error
void a3() { D2 e; e.h(); }  // error
void a4() { D2 e; e.s(); }
void a5() { D2 e; e(1); }  // error
void a6() { D2 e; int k = e; }  // error
void a7() { D2 e; e + 1; }  // error
void a8() { D2 e; e.A::g(1); }  // error
void a9() { D2 e, *q = &e; q->g(1); }  // error
struct X : D1 { int t() { return g(1); }  // error
 int u() { return h(); }  // error
 int v() { return s(); }
 int w() { return this->h(); }  // error
 int x() { return D1::h(); } };
void b1() { E1 e; e.k(1); e.l(1); e.st(); }
void b2() { E2 e; e.k(1); }  // error
void b3() { E2 e; e.l(1); }  // error
void b4() { E2 e; e.st(); }
void b5() { F2 e; e.k(1); }  // error
void b6() { F1 e; e.k(1); V2 v; v.g(1); v.h(); v(1); }
void b7() { E2 e; e.E1::k(1); }
void b8() { E2 e; e.E0::k(1); }
void f1() { D2 e; e.A::m = 1; }  // error
void f2() { D2 e; e.D1::g(1); D1 d; d.A::m = 1; }
template<class T> struct O { int operator[](int) { return 1; } int operator-(int) { return 1; } template<class U> int operator()(U) { return 1; } operator T() { return T(); } T* operator->() { return 0; } };
struct O0 : O<A> {}; struct O1 : O<A>, O0 { using O<A>::operator[]; using O<A>::operator-; using O<A>::operator(); using O<A>::operator A; using O<A>::operator->; }; struct O2 : O1 {};
void g0() { O1 o; o[1]; o - 1; o(1); A a = o; o->g(1); }
void g1() { O2 o; o[1]; }  // error
void g2() { O2 o; o - 1; }  // error
void g3() { O2 o; o(1); }  // error
void g5() { O2 o; o->g(1); }  // error
