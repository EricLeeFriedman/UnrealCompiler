// A list in braces beside constructors that a class inherits.
namespace std {
template <class E>
class initializer_list {
    const E* b;
    decltype(sizeof(0)) n;
};
}  // namespace std

struct A {
    A();
    A(std::initializer_list<int>);
};
struct B {
    B();
    B(std::initializer_list<int>);
};
struct C {
    C();
    C(std::initializer_list<const char*>);
};
struct Two : A, B {
    using A::A;
    using B::B;
};
struct Apart : A, C {
    using A::A;
    using C::C;
};
struct Own : A, B {
    using A::A;
    using B::B;
    Own(std::initializer_list<int>);
};
struct E {
    explicit E(int, int);
};
struct F : E {
    using E::E;
};
void take_two(Two);
void take_apart(Apart);
void take_own(Own);
void take_f(F);
void f() {
    take_two({1, 2});  // error
    take_apart({1, 2});
    take_apart({"a", "b"});
    take_own({1, 2});
    take_f({1, 2});  // error
    take_f(F{1, 2});
}
