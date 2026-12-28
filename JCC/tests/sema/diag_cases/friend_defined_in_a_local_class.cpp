void g();

void f() {
    void h();
    struct Local {
        friend void h() {}  // error
    };
}

struct Outer {
    friend void g() {}
};
