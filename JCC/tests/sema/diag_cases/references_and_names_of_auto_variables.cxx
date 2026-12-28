// "auto&" of what is no lvalue and "const auto&&" of one, and structured bindings with another number of names than parts.
namespace std {
template <class T>
struct tuple_size;
template <decltype(sizeof(0)) I, class T>
struct tuple_element;
}  // namespace std
struct A {
    int x, y;
};
struct Bits {
    int one : 3;
    const int two : 3;
    int three[2];
};
struct Base {
    int p;
};
struct Derived : Base {};
template <class T>
struct Pair {
    T first, second;
};
struct Tuple {
    int held;
    template <decltype(sizeof(0)) I>
    int get() const {
        return held;
    }
};
template <>
struct std::tuple_size<Tuple> {
    static constexpr int value = 3;
};
template <decltype(sizeof(0)) I>
struct std::tuple_element<I, Tuple> {
    using type = int;
};
A a;
A make();
const A make_const();
int function(int);
auto& g1 = make();                 // error
auto& [g2, g3] = make();           // error
auto [g4] = a;                     // error
static const auto&& [g5, g6] = a;  // error
struct Holder {
    static inline auto& bad = make();  // error
    static inline const auto& good = make();
};
void bound(Bits& bits, const Bits& fixed, bool c) {
    auto& r1 = make();                 // error
    auto& r2 = 3;                      // error
    auto& r3 = bits.one;               // error
    auto& r4 = static_cast<A&&>(a);    // error
    auto& r5(make());                  // error
    auto& r6{make()};                  // error
    const auto&& r7 = a;               // error
    volatile auto&& r8 = a;            // error
    const volatile auto& r9 = 3;       // error
    if (auto& [n1, n2] = make(); c) {  // error
    }
    A two[2] = {};
    for (const auto&& e : two) {  // error
    }
    [&] { auto& r = make(); }();  // error
    auto& s1 = make_const();
    auto& s2 = bits.two;
    auto& s3 = fixed.one;
    auto& s4 = make_const().x;
    auto& s5 = "abc";
    auto& s6 = function;
    const auto&& s7 = function;
    const auto&& s8 = make();
    auto&& s9 = a;
    for (const auto& e : two) {
    }
}
void named(bool c) {
    Pair<int> pair = {};
    int array[2] = {};
    Derived derived;
    Tuple tuple = {};
    auto [a1] = pair;             // error
    auto [a2, a3, a4] = pair;     // error
    auto [a5] = array;            // error
    auto [a6, a7] = derived;      // error
    auto [a8, a9] = tuple;        // error
    auto [b1, b2] = 5;            // error
    if (auto [b3] = make(); c) {  // error
    }
    A two[2] = {};
    for (auto [b4] : two) {  // error
    }
    [&] { auto [b5, b6, b7] = a; }();  // error
    auto [c1, c2] = pair;
    auto [c3, c4] = array;
    auto [c5] = derived;
    auto [c6, c7, c8] = tuple;
    for (auto& [c9, d1] : two) {
    }
}
