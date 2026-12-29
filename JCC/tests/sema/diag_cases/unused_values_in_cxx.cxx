// flags: -Wunused-value -Werror
// An expression statement that only gives a value, or the left of a comma that does, in C++ as in C.
struct V { int m; V operator+(const V&) const; volatile int vol; };
struct P { V* operator->(); };
enum E { A };
E operator|(E, E);
int foo();
#define TOUCH(x) x
void f(V v, V* pv, int* p, E e, P sp, volatile char* vc, bool b, int n) {
    v.m; // error
    pv->m; // error
    p[5]; // error
    *p; // error
    n + 1; // error
    b && b; // error
    "text"; // error
    b ? n : n + 1; // error
    int(1); // error
    1, foo(); // error
    foo(), n; // error
    for (; b; n + 1) {} // error
    v + v;
    e | e;
    sp->m;
    *vc;
    v.vol;
    (void)n;
    n = 1;
    n++;
    TOUCH(n); // error
}
