// flags: -Werror -Wunused-lambda-capture -Wunused-local-typedef -Wunused-const-variable
// Lambda captures, local typedefs and variables of the file that nothing uses (clang 20 says each of these).
struct S { S(); S(const S&); ~S(); int m; };
struct P { int m; };
void use(int);
void f1() { typedef int T; } // error
void f2() { using U = int; } // error
void f5() { typedef struct { int a; } R; } // error
void f8() { if (true) { using W = int; } } // error
static const int K = 1; // error
constexpr int K2 = 2; // error
const int K3 = 3; // error
namespace { const int K4 = 4; constexpr char K5[] = "a"; } // error
static int K6 = 1;
void g1(int x, S s, P p, int* q) { auto l = [x] {}; } // error
void g2(int x) { auto l = [&x] {}; } // error
void g3(S s) { auto l = [s] {}; }
void g4(P p) { auto l = [p] {}; } // error
void g5(S s) { auto l = [&s] {}; } // error
void g6(int x) { auto l = [y = x] {}; }
void g7(int x) { const int k = 1; auto l = [k, x] { return k + x; }; }
void g8(int* q) { auto l = [q] { return 1; }; } // error
void g9(int x) { auto l = [x] { return sizeof(x); }; }
struct M { int v; void f() { auto l = [this] {}; } void g(int x) { auto l = [this, x] { return v; }; } }; // error
template<class T> void g10(T t) { auto l = [t] {}; }
template<int N> void g11(int x) { auto l = [x] {}; }
void g() { [[maybe_unused]] typedef int T; }
volatile const int shared_by_all = 1;
