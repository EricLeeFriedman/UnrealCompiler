void Overload();
void f() {
    (void)[&Overload]() {}; // error
}
struct S {
    void g() {
        int x = 0;
        auto a = [this, &x] {};
        auto b = [y = x] {};
    }
};
