// Calls that two function templates fit equally well, neither more specialized ([temp.func.order]) nor more constrained
// ([temp.constr.order]) than the other, and calls beside them that one of the two is better for.
namespace part1 {
template <int> int f(int);
template <signed char> int f(int);
int i1 = f<1>(0);  // error
template<class T> void g(T);
template<class T> void g(T&);
void m() { float x; g(x); }  // error
template<class T> void g2(T);
template<class T> void g2(const T&);
void m2() { float x; g2(x); g2(1); }  // error
template<typename T> struct A {};
template<typename T, typename U> void f2(T&, U);
template<typename T, typename U> void f2(T&&, A<U>);
void h(int a, A<int> c) { f2(a, c); }  // error
template<typename T, typename U> void g3(const T&, U);
template<typename T, typename U> void g3(T&, A<U>);
void h3(const char b, A<int> c) { g3(b, c); }  // error
template<typename T, typename U> void foo(void (*)(T), const U &);
template<typename T, typename U> bool foo(void (*)(T &), U &);
template<typename T> requires (sizeof(T) >= 4) bool a() { return false; }
template<typename T> requires (sizeof(T) >= 4 && sizeof(T) <= 10) bool a() { return true; }
bool av = a<unsigned>();  // error
template<class T> concept C1 = sizeof(T) >= 4;
template<class T> concept C2 = sizeof(T) <= 10;
int k(C1 auto); int k(C2 auto);
int k1 = k(0);  // error
template<class T, class U> struct B { };
template<class T, class U> inline int *f3( U, B<U,T>* p = 0 );
template<         class U> inline float *f3( U, B<U,U>* p = 0 );
void g4() { f3<int>( 42 ); }  // error
template <class T, class U> void two(T, U*);
template <class T, class U> void two(T*, U);
void g5(int* p) { two(p, p); }  // error
template <class T> int r(T, int); template <class T> int r(int, T);
int r1 = r(1, 2);  // error
template <class T> void d(T, int = 0); template <class T> void d(T, char = 0);
void g6() { d(1); }  // error
template <class... T> void v(T...); template <class T, class... U> void v(T, U...); template <class T> void v(T*);
void g7(int* p) { v(p); v(1, 2); v(); }
struct S { template <class T> void m(T); template <class T> void m(T) const; template <class T> void n(T, int); template <class T> void n(int, T); };
void g8(S s) { s.m(1); s.n(1, 2); }  // error
struct Q { template <class T> Q(T, int); template <class T> Q(int, T); };
Q q(1, 2);  // error
}
namespace part3 {
template<class T> concept C1 = sizeof(T) >= 4;
template<class T> concept C2 = sizeof(T) <= 10;
template<class T> concept C3 = C1<T> && C2<T>;
template<class T> concept C4 = C1<T> || C2<T>;
template<class T, class U> concept Same = __is_same(T, U);
int a(C1 auto); int a(C2 auto); int a1 = a(0);  // error
int b(C1 auto); int b(C3 auto); int b1 = b(0);
int c(C1 auto); int c(C4 auto); int c1 = c(0);
int d(C1 auto); int d(auto); int d1 = d(0);
template <C1 T> int e(T); template <C2 T> int e(T); int e1 = e(0);  // error
template <C1 T> int g(T); template <class T> int g(T) requires C3<T>; int g1 = g(0);
template <C1 T> int h(T*); template <C2 T> int h(T); int h1 = h((int*)0);
template <C1 T, class U> int j(T, U); template <C1 T, C1 U> int j(T, U); int j1 = j(0, 0);
template <Same<int> T> int k(T); template <Same<int> T> requires C1<T> int k(T); int k1 = k(0);
template <class T> requires (sizeof(T) > 2) int l(T); template <class T> requires (sizeof(T) > 3) int l(T); int l1 = l(0);  // error
template <class T> requires (!C1<T*>) int m(T); template <class T> requires (sizeof(T) > 3) int m(T);
struct S { template <C1 T> void f(T); template <C2 T> void f(T); template <class T> void g(T) requires C1<T>; template <class T> void g(T); };
void n(S s) { s.f(1); s.g(1); }  // error
namespace X { template<class T> concept C = sizeof(T) >= 4; template <C T> int p(T); }
template <X::C T> int p(T); template <class T> requires X::C<T> && C2<T> int p(T); int p1 = p(1);
}
namespace part4 {
template<typename T> struct A {};
template<typename T, typename U> void f2(T&, U);
template<typename T, typename U> void f2(T&&, A<U>);
void h(int a, A<int> c) { f2(a, c); f2(1, c); f2(a, 1); }  // error
template<typename T, typename U> void g3(const T&, U);
template<typename T, typename U> void g3(T&, A<U>);
void h3(const char b, A<int> c, char d) { g3(b, c); g3(d, c); g3(d, 1); }  // error
template<typename T, typename U> void a(T&, U);
template<typename T, typename U> void a(const T&, A<U>);
void a1(const char b, A<int> c) { a(b, c); a(b, 1); }
template<typename T, typename U> void b(T, U);
template<typename T, typename U> void b(const T&, A<U>);
void b1(const char d, A<int> c) { b(d, c); }
template<typename T, typename U> void c(T&, U*);
template<typename T, typename U> void c(const T&, U);
void c1(const int d, int* p) { c(d, p); }  // error
template<typename T> void e(const T&, const T&);
template<typename T> void e(T&&, A<T>);
struct I { template <class T, class U> void m(T&, U); template <class T, class U> void m(T&&, A<U>); };
void i1(I i, int a, A<int> c) { i.m(a, c); }  // error
}
namespace part5 {
template<class T> concept C1 = sizeof(T) >= 1;
template<class T> concept C2 = sizeof(T) <= 99;
template<class T> concept C5 = sizeof(T) == 77;
template<class T> constexpr bool small_v = sizeof(T) <= 99;
namespace X { template<class T> concept C = C1<T>; }
// A constraint written in a clause is its own, also where a concept or another clause says the same.
template <class T> requires (sizeof(T) >= 1) int a(T&); template <X::C T> int a(T&); int a1(int i) { return a(i); }  // error
template <class T> requires (sizeof(T) >= 1) int b(T&); template <class T> requires C2<T> int b(T&); int b1(int i) { return b(i); }  // error
template <class T> requires (sizeof(T) >= 1) && C1<T> int c(T); template <class T> requires C1<T> int c(T); int c1 = c(1);
template <class T> requires small_v<T> int d(T); template <class T> requires small_v<T> && C1<T> int d(T); int d1 = d(1);  // error
template <class T> requires (!C5<T>) int e(T); template <C1 T> int e(T); int e1 = e(1);  // error
// One concept of two parameters is two constraints.
template <C1 T, class U> int f(T, U); template <class T, C1 U> int f(T, U); int f1 = f(1, 2);  // error
template <C1 T, class U> int g(T, U); template <C1 T, C1 U> int g(T, U); int g1 = g(1, 2);
// A concept named with its namespace is followed.
template <X::C T> int h(T); template <class T> requires X::C<T> && C2<T> int h(T); int h1 = h(1);
}
// A disjunction is implied by what implies an operand of it, and by no more.
namespace either {
template<class T> concept Whole = __is_integral(T);
template<class T> concept Wide = Whole<T> && sizeof(T) >= 4;
template<class T> concept Counted = requires(T t) { t + 1; };
template <Whole T> int a(T); template <class T> requires Whole<T> || Counted<T> int a(T); int a1 = a(1);
template <Counted T> int b(T); template <class T> requires Whole<T> || Wide<T> int b(T); int b1 = b(1);  // error
template <class T> requires Whole<T> || Counted<T> int c(T); template <class T> requires Wide<T> || Whole<T> int c(T); int c1 = c(1);
}
