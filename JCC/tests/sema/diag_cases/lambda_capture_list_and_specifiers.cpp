struct S {
    int m;
    void valid() {
        int x = 0, y = 0;
        auto a = [&] { return x; };
        auto b = [=, &x] { return x + y; };
        auto c = [&, x] { return x + y; };
        auto d = [this, &x, y, z = x]() mutable { return m + x + y + z; };
        auto e = [] mutable {};
        auto f = [](int v) static constexpr noexcept -> int { return v; };
        auto g = [](auto) requires true {};
        auto h = [=, this] { return m; };
        auto i = [&, *this] { return m; };
        (void)a, (void)b, (void)c, (void)d, (void)e, (void)f, (void)g, (void)h, (void)i;
    }
};
void f0() { int x = 0; auto l = [&, ] {}; } // error
void f1() { int x = 0; auto l = [x, &] {}; } // error
void f2() { auto l = []() constexpr mutable constexpr {}; } // error
void f3() { int x = 0; auto l = [x]() static {}; } // error
void f4() { auto l = []() static mutable {}; } // error
void f5() { auto l = []() static static {}; } // error
void f6() { auto l = [] requires true {}; } // error
