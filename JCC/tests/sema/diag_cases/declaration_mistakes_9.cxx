// Deduced types, structured bindings, init-captures, namespaces and deduction guides written wrong.
int values[2];
decltype(auto)* pointer_to_nothing(); // error
decltype(auto) trailing() -> int; // error
auto* address() { static int x; return &x; }
struct Base {
    virtual auto deduced() { return 1; } // error
    virtual auto written() -> int { return 1; }
    int i;
};
void captures() {
    int x = 0;
    [y = x, w{x}] {}();
    [bare()] {}(); // error
    [braced{}] {}(); // error
}
void bindings() {
    auto [a, b] = values;
    decltype(auto) [c, d] = values; // error
    auto [e, f] = values, [g, h] = values; // error
}
namespace Outer::Inner { int x; }
namespace Outer::Inner:: {} // error
template <class T> struct Guide { Guide(T); };
Guide(int) -> Guide<int>;
static Guide(char) -> Guide<char>; // error
Guide(long) -> Guide<long> {} // error
struct Derived : Base { using Base::i, Base::i; }; // error
template <class T, class U> concept Any = true;
Any<decltype(values)> auto* held = values;
void aligned() { alignas(decltype(values)) auto [a, b] = values; }
