struct A {
    int x;
    auto operator<=>(const A&) const = default; // error
};
// (Of a template, where it is used; and a deleted one needs none.)
template <class T> struct B {
    T x;
    auto operator<=>(const B&) const = default;
};
struct C {
    int& x;
    auto operator<=>(const C&) const = default;
};
