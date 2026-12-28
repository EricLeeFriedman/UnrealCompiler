// Calls that two functions of the set fit equally well.
template<class T> int a1(T); template<class T, class U> int a1(T);
template<class T, class U = int> int a2(T); template<class T> int a2(T, int = 0);
template<class A, class B> int a3(A, B*); template<class A, class B> int a3(A*, B);
template<class T> int a4(T, const T*); template<class T> int a4(const T&, const T*);
template<int N> int a5(int); template<int N> long a5(int);
template<class T> int a6(int); template<class T> int a6(long);
struct X {}; struct Y { operator X(); operator int(); };
int a7(X); int a7(int);
int a8(long); int a8(short);
struct Z { int g(long); int g(char*); void h() { g(0); } };  // error
void t1() { a2(1); }  // error
void t2() { int* p = 0; a3(p, p); }  // error
void t3() { a5<1>(0); }  // error
void t4() { Y y; a7(y); }  // error
void t5() { a8(1); }  // error
void t6() { a4<int>(1, nullptr); }  // error
int t7 = a8(1);  // error
bool t8 = a5<1>(0);  // error
void t9() { a1<int>(1); }
namespace more {
template<int N> int a5(int); template<int N> long a5(int);
void t3() { a5<1>(0); }  // error
template<class T> T b1(int); template<class T> T* b1(int);
void t4() { b1<int>(0); }  // error
template<class T> int b2(T); template<class T> int b2(T) requires true;
void t5() { b2(0); }
template<int N> int b3(int); template<int N> int b3(long);
void t6() { b3<1>('a'); b3<1>(0u); }  // error
struct S { template<class T> int m(T, int*); template<class T> int m(T, char*); };
void t7(S& s) { s.m(1, 0); s.m(1, (char*)0); }  // error
struct A { A(int); }; struct B { B(int); }; int b4(A); int b4(B); int b4(const A&, int);
void t8() { b4(1); }  // error
struct C : A { C(int); }; int b5(A); int b5(C);
void t9() { b5(1); }  // error
struct D : A { operator int(); operator C(); };
int b6(C); int b6(int*); int b6(char);
void t10(D d) { b6(d); }  // error
}
// A value that does not fit the parameter leaves one function.
namespace one_fits {
template <int N> int f1(); template <unsigned N> int f1();
template <bool N> int f2(); template <int N> int f2();
template <int N> struct I {}; template <int N> int f3(I<N>); template <long N> int f3(I<N>);
void fine() { f1<-1>(); f2<5>(); f3(I<1>()); }
void both() { f1<1>(); }  // error
template <unsigned char N> int f4();
int wide = f4<300>();  // error
enum E { a }; template <E e> int f5();
int number = f5<0>();  // error
int fits = f4<255>() + f5<a>();
}

// Not these: with some arguments written, a parameter deduced from two different arguments leaves a template out.
template <class A, class C> void sized(unsigned, C);
template <class A, class T> void sized(T, T);
void sizes() { sized<int>(0, 'a'); }
template <class A, class T> void both(T, T);
void both_kinds() { both<int>(0, 'a'); }  // error
// A literal operator named with its namespace: the ones with that suffix only.
namespace literals {
inline namespace strings { int operator""_s(const char*, decltype(sizeof(0))); }
inline namespace views { int operator""_sv(const char*, decltype(sizeof(0))); int operator"" _w(const wchar_t*, decltype(sizeof(0))); }
}  // namespace literals
int named = literals::operator""_s("a", 1) + literals::operator""_sv("a", 1);
int wide = literals::operator""_w(L"a", 1);
int not_wide = literals::operator""_w("a", 1);  // error
// A value that an enumeration's own operator makes is of the enumeration.
enum Flag : unsigned { kOne = 1, kTwo = 2 };
constexpr Flag operator|(Flag a, Flag b) { return static_cast<Flag>(static_cast<unsigned>(a) | static_cast<unsigned>(b)); }
template <Flag F> void flagged();
void flags() { flagged<kOne | kTwo>(); }
void no_flag() { flagged<kOne + kTwo>(); }  // error
// A generic lambda whose result names a call that nothing takes: not called with that argument, and no error by itself.
template <class T, bool B> struct If {};
template <class T> struct If<T, true> { using type = T; };
template <class T> typename If<T, sizeof(T) == 4>::type four(T);
template <class T> T&& made();
template <class...> using Void = void;
template <class, class L, class A> struct Calls { static constexpr bool value = false; };
template <class L, class A> struct Calls<Void<decltype(made<L>()(made<A>()))>, L, A> { static constexpr bool value = true; };
void lambdas() {
    auto lambda = [](auto x) -> decltype(four(x)) { return x; };
    static_assert(!Calls<void, decltype(lambda), char>::value);
}
