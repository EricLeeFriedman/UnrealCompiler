struct B { int Health; };
void f() { Health = 0; }                                                 // error
struct A { void f(); int get() const; int Num() const; };
void g(A& a) { a->f(); }                                                 // error
void h(A a) { int n = a.get; }                                           // error
template <class T> struct M { T& operator[](int); };
void i(const M<int>& m) { int x = m[1]; }                                // error
struct N { N(const wchar_t*); };
void j() { N n = "x"; }                                                  // error
struct S {};
template <class T> struct V { T* begin(); T* end(); };
void k(V<S> a) { for (int x : a) {} }                                    // error
void l(S (&a)[3]) { for (int x : a) {} }                                 // error
