// A qualified call of a member function that is not static, from where there is no object.
struct C {
    int get() { return 1; }
    static int make() { return 2; }
    int call() { return C::get(); }
};
struct D : C {
    int again() { return C::get(); }
};

int free_call() {
    int a = C::make();
    int b = C::get(); // error
    return a + b;
}
