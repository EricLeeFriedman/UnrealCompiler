// A member initializer whose name is declared nowhere.
struct A {
    int m;
    A() : m(1) {}
    A(int) : nothing(2) {} // error
};
struct B : A {
    B() : A() {}
    B(int) : Missing() {} // error
};
int g;
struct C {
    int m;
    C() : g(1) {} // error
    C(int) : m(1) {}
};
