struct S {
    int m;
    void f();
    void g() {
        auto a = [] { return this->m; };                        // error
        auto b = [this] { return this->m; };
        auto c = [=] { return this->m; };
        auto d = [&] { this->f(); };
        auto e = [*this] { return this->m; };
        auto h = [this] { return [] { return this->m; }; };     // error
        auto i = [self = this] { return self->m; };
        auto j = [] { struct L { int q; int r() { return this->q; } }; return 0; };
        int k = sizeof(this->m);
    }
};
struct T { void f(); };
void g(T t) { auto p = &T::f; p(); }                            // error
void h(T t) { auto p = &T::f; (t.*p)(); auto q = [](int v) { return v; }; q(1); }
