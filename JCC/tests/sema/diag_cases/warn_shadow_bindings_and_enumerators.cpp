// flags: -Werror -Wshadow
struct P { int a; int b; };
int G;
struct S { int m; static int st; void f(P p) {
    int z = 0;
    auto l1 = [](int z) { return z; };
    auto [x, y] = p;
    auto l2 = [](int x) { return x; };  // error
    auto l3 = [] { int y = 0; return y; };  // error
    { enum E1 { z0, z, st, m, G }; }  // error
    auto l4 = [y = y, z = z] { return y + z; };  // error
} };
namespace N { enum E2 { G }; }
void h() { int Q = 0; { enum { Q }; } }  // error
template <class T> void t() { int Q = 0; { enum { Q }; } }  // error
#pragma clang diagnostic ignored "-Wshadow"
void quiet() { int G = 0; }
