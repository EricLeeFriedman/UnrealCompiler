// A "..." expands what names a parameter pack, and a fold has one in one of its operands.
template <class... T> void take(T...);
template <class... T> void f1(T... t) { (1 + ...); } // error
template <class... T> void f2(T... t) { take(1 ...); } // error
void f3() { take(1 ...); } // error
template <class... T> void f4(T... t) { int x = 0; (x + ... + 1); } // error
template <class... T> void f5(T... t) { (... && true); } // error
int f6 = (1 + ...); // error
template <class... T> void f7(T... t) { (t + ... + t); } // error
template <class T> struct F8 : T... {}; // error
template <class T> void f9() { int a[] = {sizeof(T)...}; } // error
struct Base {};
template <class T> struct F10 : Base { F10() : Base()... {} }; // error
template <class T> void f11(T x) { [x...] {}; } // error
template <class T> void f12(T... t); // error
template <class... T> void f13(T... t) { [&](auto... u) { (t + ...); (3 * ...); }; } // error
template <class... T> struct List {};
template <class T> List<T...> f14(); // error
template <class T> using F15 = List<T...>; // error
template <class T> void f16(T t) { [...x = t] {}; } // error
template <class T> struct F17 : T { using T::f...; }; // error
template <class T, class U> struct Two {};

// Right.
template <class... T> void g1(T... t) { (t + ...); (0 + ... + t); (t + ... + 1); (..., take(t)); }
template <class... T> void g2(T... t) { take(t...); take(sizeof(T)...); int a[] = {0, (int)sizeof(T)...}; take(take<T>...); }
template <class... T> struct G3 : T... { G3(T... t) : T(t)... {} using T::operator()...; };
template <int... N> constexpr int g4 = (N + ... + 0);
template <class... T> void g5(T... t) { [t...] {}; [...u = t] { take(u...); }; [&](auto... v) { (v + ...); take((t + v)...); }; }
template <class... T, class... U> void g6(Two<T, U>...);
template <template <class...> class... Z> void g7(Z<int>...);
template <class... T> void g8(T&&... t) { take(static_cast<T&&>(t)...); take([](auto x) { return x; }(t)...); }
void g9(auto... a) { take(a...); take((a, 1)...); }
template <class... T> void g10(void (*...fs)(T)) { (fs(T()), ...); }
template <class T> struct Holder { template <class... U> void f(U... u) { take(T(u)...); take(this->template one<U>()...); } template <class U> int one(); };
template <class... T> struct Outer { template <class... U> struct Inner { void f(T... t, U... u) { take(t..., u...); (take(t, u), ...); } }; };
template <class... T> void g11(T... t) { (((t + ... + 0)) + ... + t); }
void variadic(const char*, ...);
template <class... T> void g12(T... t) { variadic("", t...); auto p = &variadic; p("", 1); }
template <class... T> void g13(T... t) { [...x = t] { return (x + ...); }; }
template <class T, int... N> void g14(T (&...a)[N]) { ((void)a[0], ...); }
template <class... T> void g15(T T::*... m);
template <class... T> struct G16 { struct Inner { int p; }; };
template <class... T> void g17(typename G16<T>::Inner... x);
template <class... T> struct G18 { template <T... V> struct N {}; template <T... V> void f(N<V...>); };
template <class... T> List<T*...> g19(List<List<T>...>);
template <class... T> struct G20 : T... { using T::f...; G20(const T&... t) : T(t)... {} G20(int) : T()... {} };
template <class... A, class... B> void g21(void (*)(A..., B...));
template <class T> void g22(T...); void g23(int...); template <class T> struct G24; template <class R, class... A> struct G24<R(A......)> {}; G24<int(double, char...)> g25;
