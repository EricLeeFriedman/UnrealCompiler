struct A {
    int x;
    auto operator<=>(const A&) const = default; // error
};
