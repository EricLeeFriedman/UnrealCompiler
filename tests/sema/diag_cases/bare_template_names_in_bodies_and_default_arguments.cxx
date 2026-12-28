template <class T> struct Box { static int g(int) { return 0; } static int v; typedef int type; void m() { Box::g(1); int n = sizeof(Box); Box* p = this; } };
template <class T> int Box<T>::v = 0;
template <class T> struct Derived : Box<T> { void m() { Box::g(1); } };
struct M { int x; int f(); };
int global = 1;
void valid(M m, M* p, int M::*q, int (M::*f)()) { m.*q = 1; p->*q = 2; (m.*f)(); Box<int>::g(1); const int c = 1; static int s; void h(int = c, int = global, int = sizeof(c)); }
template <class T> void t_valid() { Box<T>::g(1); int n = sizeof(Box<T>); typename Box<T>::type x = 0; }
void f1() { Box::g(1); } // error
template <class T> void f3() { Box::g(1); } // error
template <class T> void f4() { int x = Box::v; } // error
template <class T> void f5() { int n = sizeof(Box); } // error
template <class T> void f7() { Box* p; } // error
template <class T> void f8() { Box::type t; } // error
void f9(M m, int* p) { m.*p = 1; } // error
void f10(M m) { m.*5; } // error
void f11(M* m) { m->*5; } // error
void f12() { int i = 0; extern void h(int = i); } // error
void f13() { int x = 0; void h2(int y = x); } // error
struct S { int k; void a(int v = this->k); }; // error
void f14(S* = this); // error
