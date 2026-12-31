// "T(a), f(0).b;" is an expression, as nothing follows a declarator's initializer; "T(a), f(0), b;" declares three.
struct A { int a; int operator[](int*); }; A mka(int); struct L { L(int = 0); int m; };
void f(int x) {
    L(x), mka(0).a;
    { L(y), z(3); y.m = z.m; }
    L(x), mka(0).a, A{3}.a;
    int(x), mka(0).a;
    L(x), mka(0), x + 1;
    { L(w), mk2(0), q; q.m = mk2.m + w.m; }
    L(x), mka(0)[&x];
    { L(w)(4), mk2{0}, q = 5, *r = &q, u; u.m = r->m; }
    { L(g)(int), h(), (*k)() = nullptr, (&l) = *new L; l.m = h().m; }
    for (L(i)(0), e(3); i.m < 3; ++i.m) e.m = 1;
    for (L(x), mka(3).a; x < 3; ++x) ;
    if (int(v){3}) v = 4;
}
void declares() {
    L(a), mka(0), b;
    a.m = b.m;
}
void wrong(int x) {
    L(x), mka(0).b;  // error
}
