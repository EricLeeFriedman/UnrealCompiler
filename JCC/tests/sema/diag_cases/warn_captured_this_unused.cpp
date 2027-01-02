// flags: -Wunused-lambda-capture
struct B { int bm; void bf(); static void bs(); };
struct S : B {
    int m;
    static int sm;
    void f();
    void g(int Name) {
        [this]() { return m; };
        [this]() { f(); };
        [this]() { return bm; };
        [this]() { B::bf(); };
        [this]() { return *this; };
        [this]() { [this] { m = 0; }; };
        [=, this]() {}; // error
        [this, x = 0]() { return x; }; // error
        [this](auto a) { a.nothing(); }; // error
        [this, Name]() { return Name; }; // error
        [this]() { return sm; }; // error
    }
};
