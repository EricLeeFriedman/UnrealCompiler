namespace std { struct strong_ordering { static const strong_ordering less, equal, greater, equivalent; int v; }; }
struct A {
    int x;
    auto operator<=>(const A&) const = default;
};
