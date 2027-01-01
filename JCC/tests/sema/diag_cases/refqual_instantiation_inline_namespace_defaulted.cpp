struct S { void bar() const && & { } }; // error
struct T { void a() & noexcept; void b() const & ; int d() const volatile &; auto e() & -> int; };
template <class T> constexpr float bar(float x) { return x; }
template constexpr inline float bar<int>(float x); // error
template float bar<char>(float x);
namespace X {}
inline namespace X {} // error
inline namespace Y {}
namespace Y {}
extern "C" int operator"" _bad(unsigned long long); // error
extern "C++" { int operator"" _good(unsigned long long); }
struct A { template <typename> A(const A&) = default; }; // error
struct B { B(B&&) = default; B(volatile B&) = default; }; // error
struct C { C& operator=(const C&&) = default; }; // error
struct D { D(const D&&) = default; }; // error
struct E { E(const E&) = default; E(E&) = default; E& operator=(const E&) = default; E& operator=(E&&) = default; };
