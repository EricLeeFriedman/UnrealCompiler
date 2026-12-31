// The body of a generic lambda, read with the types of each call.
struct A { int f() const { return 1; } };
struct S {};
template <class V> void visit(V v) { v(1); }
void t() {
    auto a = [](auto x) { x.nope(); };  // error
    a(1);
    auto b = [](auto x) { int n = x; (void)n; };  // error
    b(S{});
    visit([](auto x) { x.nope(); });  // error
    auto c = [](auto x) { auto d = [](auto y) { y.nope(); }; d(x); };  // error
    c(1);
    auto e = [](auto x) { if constexpr (sizeof(x) > 1) x.g(); };
    e('a');
    e(true);
    auto g = [](auto x) { if constexpr (requires { x.f(); }) x.f(); };
    g(A{});
    g(1);
    auto h = [](auto self, int n) -> int { return n ? self(self, n - 1) : 0; };
    h(h, 3);
}
