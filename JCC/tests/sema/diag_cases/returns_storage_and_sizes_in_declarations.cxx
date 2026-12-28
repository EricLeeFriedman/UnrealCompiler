struct A { static int x; static int y; static thread_local int b; static int c; };
extern int A::y = 2;                                      // error
int A::x = 1;
int A::b;                                                 // error
thread_local int A::c;                                    // error
extern thread_local int z; int z;                         // error
int w; extern thread_local int w;                         // error
thread_local int v; extern thread_local int v;
template <class T> struct ST {
    ST() { return {1, 2}; }                               // error
    ~ST() { return 1; }                                   // error
    void f() { return 1; }                                // error
    void g() { return T(); }
};
template <class T> void h(T t) { return t; }
void sizes(int n) { (void)new int[-1]; }                  // error
void fine_size(int n) { delete[] new int[n]; }
struct B; struct P { virtual ~P(); };
void casts(P* p) { (void)dynamic_cast<B*>(p); }           // error
template <class T> struct V {
    int m;
    int k() { return m; }
    int f(V* p) { p->V<T>::m = 1; return p->V<T>::k() + this->V<T>::k() + p->template V<T>::k(); }
};
template <class T> auto picked(T t) -> decltype(t.vt) { return 1; }
template <class T> int picked(...) { return 2; }
struct W { typedef int vt; };
int use(V<int>* p, W w) { return p->f(p) + picked<W>(w); }
