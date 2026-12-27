// Calls of objects through conversions to pointers to functions that are ambiguous, or that nothing takes.
typedef int (*F1)(int); typedef int (*F2)(long); typedef int (*F3)(double); typedef int (*F4)(int, int);
int i1(int); int i2(long); int i3(double);
struct A { operator F1() const; operator F2() const; }; struct B { operator F2(); operator F3(); }; struct C { operator F1(); operator F1() const; }; struct D { explicit operator F1(); operator F2(); operator F3(); };
struct E { operator F1(); operator F4(); }; struct G : A { operator F1() const; }; struct H { operator F2(); operator F3(); int operator()(int); }; struct I { operator F2(); operator F3(); int operator()(char*); }; struct J { operator F1&(); operator F1*(); }; struct K { operator F2() &; operator F3() &&; }; struct Lm { template <class T> operator T*(); operator F1(); }; struct N : B { operator F3(); }; struct O1 { operator F2(); }; struct O2 { operator F3(); }; struct O : O1, O2 {};
struct X { X(int); }; struct Y { Y(int); }; typedef int (*FX)(X); typedef int (*FY)(Y); struct P { operator FX(); operator FY(); }; struct Q { explicit operator F1(); }; struct R { operator F2(); };  // plain-data-ok: the conversion the case is about

void t7(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { a(1); }
void t8(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { a(1.5); }  // error
void t9(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { a(1l); }
void t10(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { a(ch); }
void t11(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { b(1); }  // error
void t12(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { b(1.0); }
void t13(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { c(1); }  // error
void t14(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { d(1); }  // error
void t15(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { d(1l); }
void t16(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { e(1); }
void t17(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { e(1, 2); }
void t18(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { e(1.0, 2); }
void t19(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { g(1); }
void t20(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { h(1); }
void t21(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { i(1); }  // error
void t22(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { j(1); }
void t23(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { k(1); }
void t24(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { l(1); }
void t25(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { n(1); }  // error
void t26(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { o(1); }  // error
void t27(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { o(2.0); }
void t28(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { p(1); }  // error
void t29(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { q(1); }  // error
void t30(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { r(1); }
void t31(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { b(); }  // error
void t32(A a, B b, C c, D d, E e, G g, H h, I i, J j, K k, Lm l, N n, O o, P p, Q q, R r, char ch) { b("x"); }  // error
