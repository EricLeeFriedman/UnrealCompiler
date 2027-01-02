struct Ends { ~Ends(); };
struct Copies { Copies(); Copies(const Copies&); };
struct Virtual { virtual void g(); };
struct Holds { Ends e; };
struct Plain { int a; Plain(int); };
struct Assigns { Assigns& operator=(const Assigns&); };
void v(const char*, ...);
struct L { void m(const char*, ...); };
void f(Ends a, Copies b, Virtual c, Holds d, Plain e, Assigns g, L l, const Ends& r, void (*p)(const char*, ...)) {
    v("", a); // error
    v("", b); // error
    v("", c); // error
    v("", d); // error
    v("", r); // error
    v("", Ends()); // error
    l.m("", a); // error
    p("", a); // error
    v("", e, g, &a);
    (void)sizeof(v("", a), 1);
    if constexpr (false) v("", a);
}
template <class T> void t(T x) { v("", x); }
