// A conversion function of a derived class hides the base's to the same type, and an explicit constructor makes no argument.
struct B {
    operator int();
};
struct D : B {
    explicit operator int();
};
int w(int);
void f(D a) {
    int x = a;  // error
    w(a);       // error
    int y(a);
    (void)x;
    (void)y;
}
