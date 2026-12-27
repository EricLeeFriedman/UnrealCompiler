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

// Overload sets of templates and a function given to operators, bounds that overflow in a requires-clause, and bases with protected constructors that do not throw.
namespace later {
struct X {}; template <typename T> T f0(T); int f0(int); int operator-(X, float (*)(float)); int operator+(X, float (*)(float));
void g(X x) { x - &f0; x - f0; x + &f0; x - &f0<float>; (void)(x - (&f0)); }
template<class T> auto h(T x) -> decltype(x - &f0) { return x - &f0; } int hh = h(X());
template <int N> struct S { template <class T> static constexpr int m() requires (sizeof(int[N * 1073741824 + 4]) == 16) { return 1; } template <class T> static constexpr int m() requires (sizeof(int[N]) == 16) { return 2; } };
static_assert(S<4>::m<int>() == 2);
struct B { protected: B() noexcept; }; struct D : B {}; struct D2 : B { D2() = default; };
struct C { protected: C(); }; struct E : C {}; struct F : B { int x = 1; }; struct G { private: G() noexcept; friend struct H; }; struct H : G {};
struct M { protected: ~M() noexcept(false); }; struct N : M {};
static_assert(__is_nothrow_constructible(D)); static_assert(__is_nothrow_constructible(D2)); static_assert(!__is_nothrow_constructible(E)); static_assert(__is_nothrow_constructible(F)); static_assert(__is_nothrow_constructible(H));
static_assert(!__is_nothrow_constructible(N)); static_assert(noexcept(D())); static_assert(noexcept(H())); static_assert(!noexcept(E()));
}
