// What is defined twice is an error; what only looks alike is not.
template <class T> void f(T) {}
template <class U> void f(U) {}  // error
template <int A> struct X {};
template <int A> void g(X<A>) {}
template <int B> void g(X<B>) {}  // error
template <int A, int B> void g2(X<A + B>) {}
template <int C, int D> void g2(X<C + D>) {}  // error
template <class T, class U> struct M { void m(const T&, const U&); static int s; };
template <class T, class U> void M<T, U>::m(const T&, const U&) {}
template <class A, class B> void M<A, B>::m(const A&, const B&) {}  // error
template <class T, class U> int M<T, U>::s;
template <class T, class V> int M<T, V>::s;  // error
struct R { static int v; void c(int); void d() {} };
int R::v;
int R::v;  // error
void R::c(int) {}
void R::c(const int) {}  // error
void R::d() {}  // error
struct Q { friend void ff(int) {} };
void ff(int) {}  // error
void hh(int = 1);
void hh(int = 1);  // error
struct D { void c(int = 2); };
void D::c(int = 3) {}  // error
template <class T> int vt = 1;
template <class T> int vt = 2;  // error
template <class T, int... N> struct P;
template <class U, int... I> struct P<U, I...> {};  // error

template <class T, int... N> struct P<T*, N...> {};

// Not twice:
namespace ok {
template <class T, class U> struct C { void m(T); void m(U); void n(T) const; void n(T); static int s; template <class V> void t(V); void q(); ~C(); C(const C&); };
template <class T, class U> void C<T, U>::m(T) {}
template <class T, class U> void C<T, U>::m(U) {}
template <class T, class U> void C<T, U>::n(T) const {}
template <class A, class B> void C<A, B>::n(A) {}
template <class A, class B> int C<A, B>::s = 1;
template <> int C<int, char>::s = 3;
template <> void C<int, char>::q() {}
template <class A, class B> void C<A, B>::q() {}
template <class A, class B> template <class V> void C<A, B>::t(V) {}
template <class A> struct C<A, void> { void q(); static int s; };
template <class A> void C<A, void>::q() {}
template <class A> int C<A, void>::s = 1;
template <class T, class U> void a(T, U) {}
template <class U, class T> void a(T, U) {}
template <class T> struct E { typedef T type; };
template <class T> typename E<T>::type b(T) {}
template <class T> typename E<T*>::type b(T) {}
template <class T, int N> void c(T (&)[N]) {}
template <class T, int N> void c(T (&)[N + 1]) {}
template <class T, typename E<T>::type = 0> void d(T) {}
template <class T, typename E<T*>::type = nullptr> void d(T) {}
struct S { friend void ff(int); static const int k = 1; static constexpr int z = 2; void o(int = 1); void o(int, int = 2); };
void ff(int) {}
const int S::k; constexpr int S::z;
void S::o(int) {}
void S::o(int, int) {}
void h(int = 1); void h(int, int = 1); void h(int); namespace N { void h(int = 1); }
void j() { void h(int = 3); h(); }
template <class T> void w(T, int = 1); template <class T> void w(T, int) {}
template <class T> extern int ev; template <class T> int ev = 2; template <> int ev<int> = 3; template <class T> int ev<T*> = 4;
template <class T> struct F { friend void operator+(F, F) {} };
template <class T> void l(decltype(sizeof(T))) {}
template <class T> void l(decltype(sizeof(T*))) {}
template <class T, class U> struct Two;
template <class T> struct Two<T, T> {};
template <class T> concept Small = sizeof(T) < 4;
template <class T> struct One {};
template <Small T> struct One<T> {};
template <class T> requires (sizeof(T) == 8) struct One<T> {};
}

// Not the template's own parameters, or not all it takes.
template <auto V> struct Any;
template <int* V> struct Any<V> {};
template <class R, class... A, R (*F)(A...)> struct Any<F> {};
template <class T, class U> struct Outer {
    template <class X, class Y> struct Inner;
    template <class Y> struct Inner<T, Y> {};
};
template <int N> struct Same;
template <int N> struct Same<N> {};  // error

// Two literal operators have two names.
inline int operator""_one(char c) { return c; }
int operator""_two(char c);
struct Friendly {
    friend int operator""_two(char c) { return c; }
};

template <class T> __declspec(dllimport) int imported;
template <class T> __declspec(dllimport) int imported;

// Conversion functions to different types.
struct Half {
    operator float() const;
    operator double() const;
};
Half::operator float() const { return 0; }
Half::operator double() const { return 0; }
Half::operator float() const { return 1; }  // error
