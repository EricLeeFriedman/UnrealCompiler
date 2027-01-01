// A member function called with arguments none of its overloads can take is an error.
struct S {
    void f(int);
    void g(int, int);
    void over(int);
    void over(int, int);
    static void st(int);
    void inside() {
        f(1);
        st(1);
        this->f(1);
        f();            // error
        g(1);           // error
        this->g();      // error
    }
};
struct D : S {
    void inner() {
        f(1);
        S::f(2);
        f();            // error
    }
};
struct H : S {
    using S::over;
    void f(int, int);
    void test() {
        over(1);
        f(1, 2);
        S::f(1);
    }
};

void outside(S s, S* p, S& r) {
    s.f(1);
    p->g(1, 2);
    r.over(1);
    r.over(1, 2);
    S().f(1);
    S::st(1);
    s.f();          // error
    p->g(1);        // error
    r.over();       // error
    S().f(1, 2);    // error
    S::st();        // error
}

template <class T>
void in_template(T t, S s) {
    t.f();
    s.f();          // error (as clang-cl 20 has it: it depends on no parameter)
}
