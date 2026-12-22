// A function's static local, named as a reference template argument, in a function and in a
// function template's instance.
struct Foo {
    int v;
};

template <const Foo &> struct X {
    int n;
};

void g() {
    static constexpr Foo foo = {1};
    X<foo> x = {2};
    (void)x;
}

template <int> void f() {
    static constexpr Foo foo = {1};
    X<foo> x = {2};
    (void)x;
}

void h() {
    f<0>();
    f<1>();
}
