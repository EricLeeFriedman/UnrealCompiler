// An expression is looked at wherever it stands.
struct A { int v; void m(); };
struct B { int w; };
int gi(int);
extern A a;
extern B b;

// Alone: typed by no expression around it.
int in_return() { return a.nothing; }  // error
void statements(int c) {
    a.nothing;  // error
    if (a.nothing) {}  // error
    while (a.nothing) {}  // error
    for (; a.nothing;) {}  // error
    switch (c) { case 1: a.nothing; }  // error
    int* p = &c;
    p[a.nothing];  // error
    new int(a.nothing);  // error
}
// An operator with one operand.
void unary(int i, double d) {
    *a;  // error
    -a;  // error
    !a;  // error
    ++a;  // error
    a++;  // error
    *i;  // error
    *d;  // error
    &a;
    *&i;
}
// Declarations.
struct Members {
    int x;
    int width : gi(a);  // error
    static inline int inside = a + b;  // error
    Members() : x(a.nothing) {}  // error
    Members(int) : x(a + b) {}  // error
    Members(char) : x{gi(a)} {}  // error
};
struct Base { Base(int); };
struct Derived : Base { Derived() : Base(*a) {} };  // error
enum { enumerator = a + b };  // error
int bound[a + b];  // error
using Alias = decltype(a.nothing);  // error
using Alias2 = decltype(a + b);  // error
decltype(*a)* pointer;  // error
void captures() {
    auto one = [x = a.nothing] { return 1; };  // error
    auto two = [x = a + b] { return 1; };  // error
    (void)one;
    (void)two;
}
void local() {
    struct Local {
        int f() { return a + b; }  // error
        int g() { return a.nothing; }  // error
    };
}
// Nothing in it depends on the template's parameters.
template <class T> int unused() { return a + b; }  // error
template <class T> void unused_too() { *a; }  // error

// ---- all well ----
constexpr int twice(int n) { return n * 2; }
enum class Scoped : unsigned char { One = 1, Two = 2, Both = One | Two, Shifted = 1 << Two, Called = twice(Scoped::Both) };
enum Plain { first, second = first + 1, third = second | first };
struct Pointer { A& operator*(); A* operator->(); int operator[](A); bool operator!(); Pointer& operator++(); Pointer operator++(int); int operator-(); };
struct Converts { operator int*(); operator int() const; };
template <class T> struct Holder {
    T t;
    Holder(T u) : t(*u) {}
    int f() { return *t + -t; }
    decltype(t.later) g();
};
template <class T> void later(T t) { *t; -t; t.member; t + a; a + t; }
void good(Pointer p, Converts c, int A::*pm) {
    *p;
    p->v;
    p[a];
    !p;
    ++p;
    p++;
    -p;
    *c;
    -c;
    c[0];
    a.*pm;
    auto l = [q = *p, &r = a.v, n = a.v] { return n + r; };
    l();
}
using Good = decltype(a.v);
template <class T, class = decltype(*T())> int sfinae(T);
int sfinae(...);
int chosen = sfinae(a);
