template <int N> struct D {};
D<"s"> a; // error
D<1.5> b; // error
D<0x1e> c;
D<100> d;
struct S {
    constexpr S(const char*) {}
};
template <S V> struct E {};
E<"abc"> e;
constexpr int operator""_twice(long double v) { return static_cast<int>(v * 2); }
constexpr int operator""_length(const char*, decltype(sizeof 0) n) { return static_cast<int>(n); }
D<1.5_twice> f;
D<"abc"_length> g;
