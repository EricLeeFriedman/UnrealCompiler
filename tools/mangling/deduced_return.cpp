// Deduced-return functions, for the names cl.exe gives them (see the "MSVC names" workflow).
namespace N {
auto in_ns() { return 1; }
}
struct S {
    auto member() { return 2; }
    auto const_member() const { return 2.0; }
    static auto static_member() { return 'c'; }
    decltype(auto) dec() { return 3; }
};
auto f1() { return 1; }
auto f2(int a) { return a + 1.5; }
decltype(auto) f3() { return 4; }
auto& f4() { static int x; return x; }
const auto* f5() { static int x; return &x; }
auto f6() noexcept { return 7u; }
inline auto f7() { return 8LL; }
static auto f8() { return 9; }
auto f9() { return S{}; }
auto f10() { return [](int x) { return x * 2; }; }
auto f11() { static int counter; return [] { static int inner; return ++inner; }; }
template <class T> auto t1(T v) { return v; }
template <class T> decltype(auto) t2(T v) { return (v); }
template <class T> auto t3() { return [] { static int s; return ++s; }; }
template <class T> struct TS { auto m(T v) { return v; } };
int use() {
    return f1() + (int)f2(1) + f3() + f4() + *f5() + (int)f6() + (int)f7() + f8() + N::in_ns() + f10()(2) + f11()() +
           t1(1) + t2(2) + t3<int>()() + TS<int>().m(3) + S().member() + (int)S().const_member() + S::static_member() + S().dec() +
           (int)sizeof(f9());
}
// The same without a deduced return type, to see what changes.
int g1() { return [](int x) { return x * 2; }(1); }
int g2() { static int c; return [] { static int in; return ++in; }() + c; }
template <class T> int g3() { return [] { static int s; return ++s; }(); }
auto g4() { return [](int x) { return x * 2; }; }
auto g5() { return []() { return 1; }; }
inline auto g6() { return [] { static int z; return ++z; }; }
int use2() { return g1() + g2() + g3<int>() + g4()(1) + g5()() + g6()(); }
// Lambda numbering: the class names show in the names of the call instances.
template <class F> __declspec(noinline) int call(F f) { return f(); }
int h1() { return call([] { return 1; }) + call([] { return 2; }) + call([] { return call([] { return 3; }); }); }
auto h2() { return call([] { return 1; }); }
struct K { int m() { return call([] { return 1; }); } };
int h3() { static int q; return call([] { static int w; return ++w; }) + q; }
int use3() { return h1() + h2() + K().m() + h3(); }
