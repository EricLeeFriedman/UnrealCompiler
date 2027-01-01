// A generic lambda inside a lambda: whether it is "mutable", and what it captures, is its own.
void g() {
    auto o = [] {
        int local = 1;
        auto f = [n = local](auto x) mutable { n += x; return n; };
        auto h = [m = 1](auto x) mutable { m += x; return m; };
        auto i = [local](auto x) mutable { local += x; return local; };
        auto k = [local](auto x) { local += x; return local; };  // error
        return f(1) + h(2) + i(3) + k(4);
    };
    o();
}
