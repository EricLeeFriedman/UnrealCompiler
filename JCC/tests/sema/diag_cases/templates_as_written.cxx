// Mistakes in a class template that no instance is needed to see: members defined outside that match none declared,
// members declared twice, initializers that name no member, and "this" in a static member.
template<class T> struct C { void f(int); void f(T, int) const; int g() const; void h(T*) &; template<class U> void m(U); typedef T Elem; void k(Elem); static int s(); C(); ~C(); void a(int[3]); void cv(const int); };
template<class T> void C<T>::f(int) {}
template<class T> void C<T>::f(T, int) const {}
template<class T> int C<T>::g() const { return 0; }
template<class T> void C<T>::h(T*) & {}
template<class T> template<class U> void C<T>::m(U) {}
template<class T> void C<T>::k(T) {}
template<class T> int C<T>::s() { return 1; }
template<class T> C<T>::C() {}
template<class T> C<T>::~C() {}
template<class T> void C<T>::a(int*) {}
template<class T> void C<T>::cv(int) {}
template<class T> void C<T>::f(float) {}  // error
template<class T> int C<T>::g() { return 0; }  // error
template<class T> void C<T>::h(T*) {}  // error
template<class T> void C<T>::f(T, int) {}  // error
template<class T> float C<T>::s() { return 1; }  // error
template<class... A> struct V { void f(A..., int); void g(int); };
template<class... A> void V<A...>::f(A..., int) {}
template<class... A> void V<A...>::g(int) {}

template<class T> struct R1 { void f() {} void f() {} };  // error
template<class T> struct R2 { void g(int); void g(int); };  // error
template<class T> struct R3 { void g(T); void g(T*); void g(int); void h() const; void h(); };

template<class T> struct QC { int a; QC() : b(0) {} };  // error
template<class T> struct QD { int a; static void f() { this->a = 1; } };  // error
template<class T> struct QG { int a; void set(); static QG make() { QG g; g.a = 1; return g; } QG() : a(0) {} QG(int) : QG() {} };
template<class T> struct QH { union { int i; float f; }; QH() : f(0) {} };
template<class T> struct QI { T x; QI(T t) : x(t) {} QI() : QI(T()) {} using Self = QI; QI(int) : Self() {} };
template<class T> struct QJ { static void g() { struct L { int v; void h() { this->v = 0; } }; } };
struct QB { QB(int); }; template<class T> struct QK : QB { QK() : QB(1) {} }; template<class T> struct QM : T { QM() : T() {} };
template<class T> struct QN { static int f() { auto l = [] { return 1; }; return l(); } };
template<class T> struct QO { static int f() { auto l = [](this auto self, int n) -> int { return n <= 0 ? 0 : self(n - 1); }; return l(3); } static auto g() { return [](this const QN<T>&) { return 1; }; } };

namespace valid {
template<class T, class U> struct NP {};
template<class T> struct NV { using type = T; };
struct NX {}; struct NY {};
template<class T> struct NC {
    typedef T value_type; typedef const T& Arg; struct In {};
    void a(T); void a(T*); void a(T&&);
    void b(Arg); void b(value_type*, int);
    In c(In, T); typename NV<T>::type d(typename NV<T>::type) const;
    void e(NC); void e(NC<T*>);
    void f(const T); void g(T[4]); void h(void(T)); void i(value_type (&)(int));
    static void j(NC&, const NC<T>&);
    auto k(T t) -> decltype(t); auto l() const noexcept;
    NC& operator=(const NC&); T* operator->(); operator T() const; template<class U> operator U() const;
    void m(int = 0, T = T()); void n(...); void o(T, ...);
    friend void fr(NC) {}
};
template<class T> void NC<T>::a(T) {}
template<class T> void NC<T>::a(T*) {}
template<class T> void NC<T>::a(T&&) {}
template<class T> void NC<T>::b(const T&) {}
template<class T> void NC<T>::b(T*, int) {}
template<class T> typename NC<T>::In NC<T>::c(typename NC<T>::In, T) { return {}; }
template<class T> typename NV<T>::type NC<T>::d(typename NV<T>::type x) const { return x; }
template<class T> void NC<T>::e(NC<T>) {}
template<class T> void NC<T>::e(NC<T*>) {}
template<class T> void NC<T>::f(T) {}
template<class T> void NC<T>::g(T*) {}
template<class T> void NC<T>::h(void (*)(T)) {}
template<class T> void NC<T>::i(T (&)(int)) {}
template<class Z> void NC<Z>::j(NC<Z>&, const NC&) {}
template<class T> auto NC<T>::k(T t) -> decltype(t) { return t; }
template<class T> auto NC<T>::l() const noexcept { return 0; }
template<class T> NC<T>& NC<T>::operator=(const NC<T>&) { return *this; }
template<class T> T* NC<T>::operator->() { return nullptr; }
template<class T> NC<T>::operator T() const { return T(); }
template<class T> void NC<T>::m(int, T) {}
template<class T> void NC<T>::n(...) {}
template<class T> void NC<T>::o(T, ...) {}
template<int N> struct ND { void a(int (&)[N]); void b(NP<int[N], NX>); };
template<int M> void ND<M>::a(int (&)[M]) {}
template<int M> void ND<M>::b(NP<int[M], NX>) {}
template<class... A> struct NF { void a(A...); void b(int, A...); };
template<class... B> void NF<B...>::a(B...) {}
template<class... B> void NF<B...>::b(int, B...) {}
}
