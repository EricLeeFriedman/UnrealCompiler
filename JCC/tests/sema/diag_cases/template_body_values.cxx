// A value that cannot be used as it is, in a template's body and depending on no parameter.
struct S { int a; static int sv; };
struct P { int v; };
S gs; S* gp;
template <class T> void a(T) { gs = 1; } // error
template <class T> void b(T) { const int k = 1; k = 2; } // error
template <class T> void c(T) { P p(gs); } // error
template <class T> void d(T) { P p{1, 2}; } // error
template <class T> void e(T) { P p = {gs}; } // error
template <class T> void f(T) { gs[0] = 1; } // error
template <class T> void g(T) { delete gs; } // error
template <class T> void h(T) { gp(); } // error
template <class T> struct C { int n; void m() const { n = 1; } }; // error
// (Valid, or depending on a parameter.)
struct W { W(int); operator int() const; W& operator=(int); int operator[](int) const; void operator()() const; };
W gw{1};
template <class T> struct D { int n; T t; mutable int m; void f() const { m = 1; t = 1; } void g() { n = 1; t.x = 2; } };
template <class T> void i(T t, T* q) { gw = 1; int x = gw; x = gw[0]; gw(); W w = 2; P p{1}; P r = {2}; t = 1; gs.a = t; q->a = 1; delete q; delete gp; const T k = 1; gp->a = x; }
template <class T> void j(T) { int x = 0; int* px = &x; *px = 1; px[0] = 2; ++x; x += 1; x = x ? 1 : 2; const int* cp = &x; cp = px; W v{x}; v = x; }
