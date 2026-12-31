struct X { int i; static int j; enum E { e }; };
using X::i; // error
void local() { using X::j; } // error
using X::e;
namespace N { int v; struct Y {}; }
using N::v;
using N::Y;
auto n(1, 2, 3); // error
auto p({4, 5, 6}); // error
auto c = (1, 2);
auto d((1, 2));
auto x(1);
void captures() {
    auto l = [a(1, 2)] { return 0; }; // error
    auto m = [a(1)] { return a; };
}
void handler() {
    try {} catch (auto a) {} // error
}
struct F { friend auto; }; // error
void takes(void (*f)(auto y)); // error
void takes_decltype(decltype(auto) v); // error
void abbreviated(auto v);
struct H { void h(auto); };
auto two() -> void, three() -> void; // error
auto one() -> int;
auto (*fp)(int) -> int;
template <class T> struct Base { enum { from_base }; };
struct Derived : Base<int> { enum class In { listed }; using enum In; };
using Derived::from_base;
using Derived::listed;
