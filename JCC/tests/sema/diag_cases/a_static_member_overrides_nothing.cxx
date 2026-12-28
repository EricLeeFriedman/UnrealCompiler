struct S {
    static void f() override; // error
    static void g() final; // error
    static void h();
};
