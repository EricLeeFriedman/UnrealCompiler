// "override" where nothing is virtual, members of a made constructor that get no value, parameters a lambda does not capture.
struct B { virtual ~B() {} virtual void f(); };
struct D : B {
    D() override {}  // error
    void f() override;
    template <class T> void g() override;  // error
};
template <class P> struct Holds {
    const P& m;
    const int n = 1;
    Holds(const P& p) {}  // error
};
template <class P> struct Given {
    const P& m;
    const P value;
    Given(const P& p) : m(p), value(p) {}
    Given(const P& p, int) : Given(p) {}
};
template <class P> struct Never { const P& m; Never() {} };
int x = 1;
void make() {
    Holds<int> h(x);
    Given<int> g(x), k(x, 1);
}
struct R { static int count; int n; bool has() const; };
int captured(const int& a, const int b, const R& r) {
    auto in_words = [] { return sizeof(a) + noexcept(b); };
    auto taken = [&a, b] { return a + b; };
    auto all = [&] { return a + r.n; };
    auto own = [](int a) { return a; };
    auto bad = [] { return a; };  // error
    auto also = [] { return b; };  // error
    auto member = [] { return r.has(); };  // error
    return taken();
}
struct Delegates {
    Delegates(int, int = 0) {}
    Delegates() : Delegates(1) {}
    Delegates(float) : Delegates{1, 2} {}
    Delegates(char) : Delegates(1, 2, 3) {}  // error
};
