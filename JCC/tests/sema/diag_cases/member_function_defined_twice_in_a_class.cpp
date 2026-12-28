struct S {
    void f() {}
    void f() const {}
    void g(int) {}
    void g(long) {}
    void h() & {}
    void h() && {}
    static void k() {}
    void k(int) {}
    void f() {}  // error
    void m() {}
    void m() {}  // error
    struct In {
        void z() {}
        void z() {}  // error
    };
};
