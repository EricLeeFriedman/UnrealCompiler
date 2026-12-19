struct A {};
struct B { int operator+(B) const; };
template <typename T> requires (T{} + T{})
void m(T) {}
template <typename T> requires (T() + T())
void n(T) {}
void f(A a, B b) {
    m(a);  // error
    n(a);  // error
    m(b);
    n(b);
}
