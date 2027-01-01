// A mistake in a template's body that depends on no parameter is reported where the template is never used.
struct S { int a; void f(int); };
template <class T> struct Tm { T v; };
S gs; S* gp;
template <class T> void a(S* s) { s.a = 1; } // error
template <class T> void b(S s) { s->a = 1; } // error
template <class T> void c(T) { gp.a = 1; } // error
template <class T> void d(T) { Tm<int> t; t.w = 1; } // error
template <class T> void e(T) { int q = 0; q.a = 1; } // error
template <class T> void f(T) { S s; s.a.b = 1; } // error
template <class T> struct C { S* s; void m() { s.a = 1; } }; // error
template <class T> void g(T t, Tm<T> u, T* p) { t.a = 1; t->b = 2; u.w = 3; u.v.x = 4; p->a = 5; p->b.c = 6; }
template <class T> void h(S s, S* p, Tm<int> t) { s.a = 1; p->a = 2; t.v = 3; auto q = T(); q.nope = 1; }
