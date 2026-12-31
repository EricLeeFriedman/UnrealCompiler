// A class's call operator template that cannot take the arguments, and a range-for whose class variable no element becomes.
struct A {
    int a;
};
struct Less {
    template<class L, class R> auto operator()(L&& l, R&& r) const -> decltype(l < r);
};
struct Number {
    bool operator<(const Number&) const;
};
struct Other {
    int b;
};
struct Derived : Other {};
struct Taken {
    Taken(const A&);  // plain-data-ok: a test of what jcc says of a converting constructor
};
struct Pointers {
    A* p;
    A& operator*() const { return *p; }
    Pointers& operator++() { ++p; return *this; }
    bool operator!=(const Pointers& o) const { return p != o.p; }
};
struct Values {
    Derived operator*() const;
    Values& operator++();
    bool operator!=(const Values&) const;
};
struct As {
    Pointers begin();
    Pointers end();
};
struct Deriveds {
    Values begin();
    Values end();
};
void f(A a, Number n, As as, Deriveds ds) {
    Less{}(n, n);
    Less{}(a, a);                       // error
    for (const Other& x : as) (void)x;  // error
    for (const A& x : as) (void)x;
    for (A x : as) (void)x;
    for (Taken x : as) (void)x;
    for (const Taken& x : as) (void)x;
    for (const Other& x : ds) (void)x;
    for (Other x : ds) (void)x;
    for (auto&& x : ds) (void)x;
}
