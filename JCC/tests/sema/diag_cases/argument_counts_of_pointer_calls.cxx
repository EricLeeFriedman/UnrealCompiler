int f(int);
struct H { int (*cb)(int, int); void run() { cb(1); } };  // error
void a1() { int (*p)(int) = f; p(); }  // error
void a2() { int (*p)(int) = f; p(1, 2); }  // error
void a3(void (&r)()) { r(1); }  // error
void a4(void (*v)(int, ...)) { v(1, 2, 3); v(1); }
template <class T> struct W {
    int j;
    W() : j(1, 2) {}  // error
};
template <class T> struct V {
    T t;
    const T* m;
    int k;
    V(T* s) : t(1, 2), m(s, 0), k(s ? 1 : 2, 0) {}
};
enum class Kind { a };
typedef int Index;
template <class T> struct Sp { T* p; };
template <class T> struct U {
    Index i;
    const T* const k;
    int (*fp)(int);
    int b : 3;
    Kind e;
    U() : i(1, 2), k(nullptr, 0) {}  // error
    U(int x) : i(x, x + 1) {}  // error
    U(char) : fp(nullptr, 0) {}  // error
    U(bool) : b(1, 2) {}  // error
    U(long) : e(Kind::a, Kind::a) {}  // error
    U(Kind* q) : e{*q, *q} {}  // error
    T t;
    U(float) : i(t, 0), k(t, 0) {}
    template <class O> U(const Sp<O>& o) : i(o.p != nullptr ? 2 : 1, 0) {}
};
void _callback(int);
void (*_hook)(int) = _callback;
void a5() { _hook(1, 2); }  // error
