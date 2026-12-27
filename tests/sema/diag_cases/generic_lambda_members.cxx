// A member a generic lambda names of its parameter, that the argument's class does not have.
struct V { double X; void Norm(); struct In { int q; } In1; static int S; enum { E1 }; };
struct W { int Y; };
struct D : V {};
template<class T> struct P { T* operator->(); T val; };
void f(W w, V v, D d, V* pv, P<V> pp, const V& cv) {
    auto a = [](auto& x) { x.Norm(); };  // error
    a(w);
    auto b = [](auto x) { x->Norm(); };
    b(pv); b(pp);
    auto c = [](auto&& x, int n) { double z = x.X + x.S + x.E1 + x.In1.q; (void)z; };
    c(v, 1); c(d, 2);
    auto e = [](auto x) { return x.Nope; };  // error
    e(v);
    auto g = [](auto* p) { p->Missing = 1; };  // error
    g(pv);
    auto h = [](auto x) { if constexpr (sizeof(x) > 4) x.Norm(); };
    h(w);
    auto i = [](auto x) { x.val.Norm(); x.operator->(); };
    i(pp);
    auto j = [](auto x) { auto y = [](W x) { return x.Y; }; return x.X; };
    j(cv);
    auto k = [](V x) { return 1; };
    auto m = [](auto x) { struct Q { int r; } x2{1}; (void)x2.r; x.V::Norm(); x.~decltype(x)(); };
    m(v);
    auto o = []<class T>(T x) requires requires { x.Y; } { return x.Y; };
    o(w);
}

// A parameter with a type of its own is not of the argument's class, which converts to it.
struct ConvertsTo { int size() const; };
struct Converted { operator ConvertsTo() const; };
int sized(Converted c) {
    auto f = [](auto a, ConvertsTo s) { return s.size() + a; };
    auto g = [](auto a, ConvertsTo) { return a.size(); };  // error
    return f(1, c) + g(c, c);
}
