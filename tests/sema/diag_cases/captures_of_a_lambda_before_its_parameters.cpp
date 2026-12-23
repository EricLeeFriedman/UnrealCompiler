struct A { int v; };
template <class F> int call(F f) { return f(1); }
int with(int a, int b = 1) { return call([a](int x) { return a + x; }) + b; }
int run(int a) { return call([b = a](int x) { return b + x; }) + [](void) { return 1; }(); }
A operator+(A a, A b) {
    auto add = [](int x, int y = 0) { return x + y; };
    return A{add(a.v, b.v)};
}
