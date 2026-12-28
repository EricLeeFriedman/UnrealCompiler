// The name of several functions, or of a function template, says no type where nothing says which is meant.
int f(int);
int f(char);
int alone(int);
int alone(const int);
template <class T> int made(T);
struct Base { int u(int); };
struct Of {
    int v(int);
    int v(int) const;
    static int w(int);
    static int w(short);
    template <class T> static int x(T);
    int y(int);
};
struct Derived : Base {
    using Base::u;
    int u(int);
};
auto a1 = f;  // error
auto a2 = &Of::v;  // error
auto a3 = Of::w;  // error
auto a4 = &Of::x;  // error
auto a5 = made;  // error
auto a6{f};  // error
auto a7(&f);  // error
const auto& a8 = f;  // error
auto const a9 = f;  // error
decltype(auto) a10 = f;  // error
void body() {
    static auto b1 = &f;  // error
    auto* b2 = f;  // error
    auto b3 = f(1);
    auto (*b4)(int) -> int = f;
}

auto c1 = alone;
auto c2 = made<int>;
auto c3 = &made<int>;
auto c4 = &Of::y;
auto c5 = &Derived::u;
auto c6 = &Of::x<int>;
auto (&c7)(char) -> int = f;
auto c8 = static_cast<int (*)(int)>(f);
int (*c9)(char) = &f;

// (One declared after the name is not among them.)
int late(int);
template <auto P> struct Holds { };
auto d1 = late;
auto d2{&late};
Holds<late> d3;
int late(char);
auto d4 = late;  // error
