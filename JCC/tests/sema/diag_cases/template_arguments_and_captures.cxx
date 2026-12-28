template <class T> struct TArray {};
template <class K, class V> struct TMap {};
template <int N> struct F {};
template <class T> requires (sizeof(T) > 4) struct Big {};
template <class T, class A = int> struct D {};
TArray<> a;                                       // error
TArray<int, int> b;                               // error
TMap<int> c;                                      // error
TArray<5> d;                                      // error
F<int> e;                                         // error
Big<char> f;                                      // error
using M = TMap<int>;                              // error
void g(TArray<> x) {}                             // error
D<int> h; D<int, char> i; F<sizeof(int)> j; Big<double> k;
int global;
void l() {
    int x = 0;
    static int s;
    auto a1 = [x, x] {};                          // error
    auto placeholders = [_ = 1, _ = 2] {};
    auto a2 = [=, x] {};                          // error
    auto a3 = [&, &x] {};                         // error
    auto a4 = [global] {};                        // error
    auto a5 = [&s] {};                            // error
    auto a6 = [x = global, &s = global] {};
}
struct S {};
void m() { auto q = [](int v) -> S { return v; }; }   // error
void n() { auto q = [](S v) -> S { return v; }; }
