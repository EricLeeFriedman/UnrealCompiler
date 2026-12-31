struct X { union { float f2; double d; struct { int q; }; }; int f; };
void g(struct X x) {
    x.f3 = 0;                                                       // error
    x.f2 = 1;
    x.q = 1;
    x.d = 0;
}
struct T { int tt; };
typedef struct { int uu; } U;
struct Y { struct T; U; int f; };
void h(struct Y y) { y.tt = 1; y.uu = 2; y.f = 3; }
struct W { struct Tag { int w; }; union { struct T; int e; }; };
void i(struct W w) { w.w = 1; w.tt = 2; w.e = 3; }
struct V { int a, *b[3]; union { int c[2]; } n; struct { int m, k : 3, : 2; }; };
void j(struct V v) {
    v.m = 1;
    v.nothing = 1;                                                  // error
}

void nothing(void);
void lengths(void) {
    int r[nothing()];                                               // error
}
const char *a = "\u0001";                                           // error
const char *b = "\u0024\u0040\u0060\u00FC\U00010400";
