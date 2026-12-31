// flags: -Werror -Wvla-cxx-extension
struct P { int x; };
constexpr int three() { return 3; }
void f(int n) {
    int a[n];  // error
    P b[n][3];  // error
    int c[2][n];  // error
    const int k = 3; int d[k];
    int e[three()];
    constexpr int q = 2; int g[q * sizeof(P)];
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wvla-cxx-extension"
    int h[n];
#pragma clang diagnostic pop
#pragma clang diagnostic ignored "-Wvla-extension"
    int i[n];
}
template <class T> void t() { int b[sizeof(T)]; T d[4]; }
template <int N> void u() { int b[N]; int c[N + 1]; }
