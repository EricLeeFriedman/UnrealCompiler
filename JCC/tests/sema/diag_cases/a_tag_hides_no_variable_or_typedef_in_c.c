// C keeps tags apart from the names of variables, functions, enumerators and typedefs: a tag of a block hides none of the blocks around it.
int f(int n) {
    struct n { int a; };
    struct n m;
    m.a = n;
    return n + m.a;
}
enum { Q = 3 };
int g(int);
typedef struct Foo { int x; } Bar;
int h(void) {
    struct Q { int a; };
    enum g { G = 7 };
    struct Bar { char c; };
    struct Bar b;
    Bar d = {0};
    d.x = g(Q);
    b.c = 2;
    _Static_assert(sizeof(Bar) == sizeof(int) && sizeof(struct Bar) == 1, "");
    return d.x + b.c + G;
}
struct S { int a; };
int S(int x) {
    struct S { char c; } s;
    s.c = (char)x;
    s.a = 1;  // error
    return x != 0 ? S(x - 1) : s.c;
}
typedef struct A { int x; } B;
typedef struct B { char c; } A;
int k(A* a, B* b, struct A* c, struct B* d) { return a->c + b->x + c->x + d->c; }
int l(B* b) { return b->c; }  // error
