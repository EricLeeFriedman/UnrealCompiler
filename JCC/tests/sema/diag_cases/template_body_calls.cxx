// A call in a template's body that depends on no parameter is judged where the template is never used.
struct S { void f(int); int g(int, int = 0); static int st(); };
template <class T> struct Tm { void h(T); };
namespace N { void nf(int); }
void plain(int);
S gs;
template <class T> void a(T) { gs.f(); } // error
template <class T> void b(T) { gs.f("t"); } // error
template <class T> void c(S* s) { s->g(); } // error
template <class T> void d(T) { S::st(1); } // error
template <class T> void e(T) { N::nf("t"); } // error
template <class T> void f(T) { Tm<int> t; t.h(); } // error
template <class T> struct C { S s; void m() { s.f(1, 2); } }; // error
// (What depends on a parameter, and an unqualified call, are left to the instance.)
template <class T> void g(T t, Tm<T> u) { gs.f(t); gs.f(t.x); gs.g(T(), 2); N::nf(t); u.h(); plain("x"); T::f(); }
template <class T> void h(S s) { s.f(1); s.g(2); gs.g(3, 4); S::st(); N::nf(5); }
