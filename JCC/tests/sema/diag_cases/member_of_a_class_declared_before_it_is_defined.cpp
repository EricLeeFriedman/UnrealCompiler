// A member function's address to a pointer to a member of a derived class, where the base was declared before it was defined.
struct B;
using E = int (B::*)(int);
struct B {
    int f(int);
};
struct D : B {};
struct Other {};
void u() {
    int (D::*p)(int) = &B::f;
    int (Other::*q)(int) = &B::f;  // error
    p = 0;
    q = 0;
}
