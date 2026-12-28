// A function written with no type is wrong unless it is a conversion or a deduction guide.
struct A {
    operator int();
    g(int);   // error
};
A::operator int() { return 0; }
f(int y) { return y; }   // error
template <class T> struct B { T v; };
template <class T> B(T) -> B<T>;
int ok(int z) { return z; }
