// "new" of a class with a pure virtual function that nothing overrides is wrong.
struct Base {
    int v;
    virtual void f() = 0;   // plain-data-ok: the case is about a pure virtual function
};
struct Mid : Base {
    virtual void f();   // plain-data-ok: overrides it
};
struct Still : Mid {
    virtual void f() = 0;   // plain-data-ok: pure again
};
struct Deeper : Still {
    int w;
};
void test() {
    (void)new Base;     // error
    (void)new Mid;
    (void)new Still;    // error
    (void)new Deeper;   // error
}

Base object;     // error
Base list[2];    // error
Mid fine;
Base* pointer = 0;
Base& reference_ok(Base& r) { return r; }
void locals() {
    Base local = {};   // error
    Mid ok_local = {};
}
