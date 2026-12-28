void f() {
    struct X {
        static int a;  // error
        int b;
        static void g() {}
    };
}

struct Outer {
    static int ok;
};
