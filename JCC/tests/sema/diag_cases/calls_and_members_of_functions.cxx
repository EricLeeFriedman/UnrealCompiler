struct R { int x; };
struct S { int (*arr[2])(int); int (S::*mf)(int); int m(int, int = 0); };
int (*gf())(int);
void a1(int (*p)(int)) { (*p)(1, 2); }  // error
void a2(int (*p)(int)) { (p)(1, 2); }  // error
void a3() { gf()(1, 2); }  // error
void a4() { (*gf())(1, 2); }  // error
void a5(S s) { s.arr[0](1, 2); }  // error
void a6(S s) { (s.*s.mf)(1, 2); }  // error
void a7(int x) { int d(int, int = 3); (d)(x); (d)(x, x); }
void a8(S s) { (s.m)(1); (s.m)(1, 2); }
template <class T> void a9(int (*p)(int)) { p(1, 2); }  // error
template <class T> void b1(int (*p)(int), T t) { p(t, t); }
template <class T> void b2(T p) { p(1, 2); }
void b3(R (&h)()) { (h).x; }  // error
void b4(R (&h)()) { (*h).x; }  // error
R o(int); R o(char);
void b5() { o.x; }  // error
template <class T> R tf(T);
void b6() { tf.x; }  // error
void b7(R (*pf)()) { pf->x; }  // error
template <class T> void b8(R (&h)()) { h.x; }  // error
template <class T> void b9(T h) { h.x; h->x; }
void c1(R* r) { (r)->x; (*r).x; }
