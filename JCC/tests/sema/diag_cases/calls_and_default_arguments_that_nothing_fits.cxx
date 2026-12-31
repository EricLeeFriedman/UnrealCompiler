// Calls of lambdas, of objects and of what a call gives that take nothing given, default arguments that name what is not there once they are used,
// a closure with captures made of nothing, and decltype of an overloaded name.
struct S {}; enum class En { a };
template <class T> struct D { D(int n = T::error); }; void g() { D<int> d; }  // error
template <class T> struct D2 { D2(int n = T::error); }; void g2() { D2<S> d{}; }  // error
template <class T> struct D3 { D3(int, int n = T::error); }; void g3() { D3<int*> d(1); D3<S> e(1, 2); }  // error
template <class T> struct D4 { void f(int n = T::error); }; void g4(D4<int>& d) { d.f(1);  // error
 d.f(); }
template <class T> struct D5 { static int h() { return T::x; } }; int g5() { return D5<int>::h(); }  // error
template <class T> int h1() { if constexpr (sizeof(T) == 1) { return T::x; } return 1; } int g6() { return h1<int>(); }
template <class T> int h2() { return T::x; } int g7() { return h2<int&>(); }  // error
template <class T> concept HasX = requires { T::x; }; template <class T> int h3() { if constexpr (HasX<T>) return T::x; else return 2; } int g8() { return h3<int>() + h3<En>(); }
template <class T, class = void> struct H { static const int v = 1; }; template <class T> struct H<T, decltype((void)T::x)> { static const int v = T::x; }; int g9() { return H<int>::v + H<S>::v; }
template <class T> struct Q { typename T::type* f(); int g() { return 1; } template <class U = typename T::x> int k(); static constexpr int z = T::x; }; void g10() { }
template <class T> struct R { int g() { return 1; } int bad() { return T::x; } }; int g11() { R<int> r; return r.g(); }
template <class T> struct R2 {
 using X = typename T::type; }; void g12() { R2<int> r; }  // error
template <class T> void nm(T t) { t.~T(); using V = int; t.T::~T(); } void g13() { nm(1); }
int two(int); int two(double); struct M { static void s(); static void s(int); void o(); };
decltype(two)* p1;  // error
decltype(M::s)* p2;  // error
decltype(two(1)) p3;
using TW = decltype(two);  // error
template <class T> void cap(int i) { auto x = [i] {}; auto y = [] {}; decltype(y) y2; auto z = [=] {}; auto x2 = x;
 decltype(x) y3;  // error
 decltype(z) z3;  // error
 decltype(y) y4{}; (void)y4; (void)y2; } void g14() { cap<int>(1); }
void g15() { auto q = [](int a, auto... r) { return a; }; q(1); q(1.5, 2); q('a', S{});
 q(S{});  // error
 q("s", 1); auto v = [](auto a, S b = {}) {}; v(1); v(1, S{});  // error
 v(1, 2); }  // error
int num(); int* ptr(); auto (*fp())(int) -> int; using F1 = int (*)(int); struct Conv { operator F1() const; }; Conv conv(); struct Fn { int operator()(int); }; Fn fun();
void g16() { fp()(1); conv()(1); fun()(1);
 num()(1);  // error
 ptr()(1); }  // error
template <class F, class... A> void inv(F f, A... a) {
 f(a...); }  // error
void g17() { inv(fun(), 1); inv(fun(), 'c'); inv(conv(), 1); inv(fun(), 1.5); inv([](int) {}, 1); }
void g18() { inv(fun(), S{}); }
