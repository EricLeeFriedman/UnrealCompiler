// Valid code that was refused: aggregates in parentheses from one list, lambdas of which another is called, "T&& t = s;" and "5 > a".
namespace n1 {
struct X { int v; X() : v(1) {} X(int x) : v(x) {} X(int x, int y) : v(x * y) {} ~X() {} };
struct D : X { int* m{}; };
struct F { X x; int* m{}; };
void f() { D a({4, 5}); }
void g() { F b({6, 7}); }
}
namespace n2 {
template <class... Ts> struct Overloaded : Ts... { using Ts::operator()...; };
template <class... Ts> Overloaded(Ts...) -> Overloaded<Ts...>;
struct Str { int len; };
template <class F> int Call(F&& f) { return f(5) + f(Str{7}); }
int run() { return Call(Overloaded{[](const auto& v) { return (int)v * 100; }, [](const Str& s) { return s.len * 2; }}); }
}
namespace n3 {
struct B { B() = default; B(const B&); B(B&&); };
struct D : B {};
struct L3 { operator D() const; operator D&(); };
void f() { L3 c; B x = c; B&& y = c; }
}
namespace std { struct strong_ordering { int v; friend bool operator<(strong_ordering o, int) { return o.v < 0; } friend bool operator<(int, strong_ordering o) { return o.v > 0; } friend bool operator>(strong_ordering o, int) { return o.v > 0; } friend bool operator>(int, strong_ordering o) { return o.v < 0; } }; }
struct Key { int v; std::strong_ordering operator<=>(const Key&) const; friend std::strong_ordering operator<=>(const Key&, int); };
bool f(Key a) { return 5 > a; }
