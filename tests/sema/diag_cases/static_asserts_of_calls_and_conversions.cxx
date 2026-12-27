// What static_asserts ask of calls, conversions and types that has one certain answer, and was given another: each here is true but
// those marked "error".
template<class T> T&& dv() noexcept;
template<class...> using void_t = void;
template<bool, class T = void> struct eif {};
template<class T> struct eif<true, T> { using type = T; };

namespace overloads_asked_at_namespace_scope {
template<class T = int> constexpr int e1(int) { return 1; }
constexpr int e1(long) { return 2; }
static_assert(e1(0) == 1);
static_assert(e1(0L) == 2);
static_assert(e1(0) == 2);  // error
}

namespace destructors_and_implicit_lifetimes {
struct DD { ~DD() = delete; };
struct Sub { DD d; };
struct UD { ~UD() {} };
static_assert(__builtin_is_implicit_lifetime(DD));
static_assert(__builtin_is_implicit_lifetime(const DD));
static_assert(__builtin_is_implicit_lifetime(Sub));
static_assert(!__builtin_is_implicit_lifetime(UD));
struct P1 { public: P1() = default; ~P1() = default; P1(const P1&) = delete; P1& operator=(const P1&) = delete; private: int n; };
struct P2 { public: P2() = default; ~P2() = default; P2(const P2&) = delete; P2& operator=(const P2&) = delete; private: int n{0}; };
struct P3 { public: P3() {} ~P3() = default; P3(const P3&) = delete; P3& operator=(const P3&) = delete; private: int n; };
static_assert(__builtin_is_implicit_lifetime(P1));
// (clang 20.1.8 says these two are, by the deleted copy; the standard and later ones take no deleted constructor.)
static_assert(!__builtin_is_implicit_lifetime(P2));
static_assert(!__builtin_is_implicit_lifetime(P3));
struct Copied { Copied(int); Copied(const Copied&); };
struct Moved { Moved(int); Moved(const Moved&); Moved(Moved&&) = default; };
struct HoldsCopied { HoldsCopied(int); Copied c; };
struct HoldsMoved { HoldsMoved(int); Moved m; };
static_assert(!__builtin_is_implicit_lifetime(Copied));
static_assert(__builtin_is_implicit_lifetime(Moved));
static_assert(!__builtin_is_implicit_lifetime(HoldsCopied));
static_assert(__builtin_is_implicit_lifetime(HoldsMoved));
}

namespace operators_and_surrogates {
struct Os { Os& operator>>(int&); }; struct Priv : private Os {}; struct Pub : Os {}; Priv& operator>>(Priv&, int&);
template<class I, class T, class = void> constexpr bool ext = false; template<class I, class T> constexpr bool ext<I, T, void_t<decltype(dv<I>() >> dv<T>())>> = true;
static_assert(ext<Priv&, int&>);
static_assert(!ext<Priv, int&>);
static_assert(ext<Pub, int&>);
template<class F, class A, class = void> constexpr bool inv = false; template<class F, class A> constexpr bool inv<F, A, void_t<decltype(dv<F>()(dv<A>()))>> = true;
struct AF { int operator()(long); int operator()(long long); };
static_assert(!inv<AF, int>);
using P4 = int (*)(long); using P5 = int (*)(long long); struct AC { operator P4(); operator P5(); };
static_assert(!inv<AC, int>);
struct MU { operator int(); operator short(); }; struct Co { int operator()(double); int operator()(int*); };
static_assert(!inv<Co, MU>);
struct IA { private: int operator()(int); };
static_assert(!inv<IA, int>);
struct EX { explicit operator P4(); };
static_assert(!inv<EX, int>);
struct IC { private: operator P4(); };
static_assert(!inv<IC, int>);
struct Conv { int operator()(int) const; }; struct ExI { explicit operator int(); }; struct PrI { private: operator int(); }; struct AmbI { operator long(); operator short(); };
static_assert(!inv<Conv, ExI>);
static_assert(!inv<Conv, PrI>);
}

namespace conversions_of_a_class {
struct I32 { int n; template<class = void> explicit operator int() const = delete; operator long long() const noexcept { return n; } };
static_assert(!__is_constructible(int, I32));
static_assert(__is_convertible(I32, int));
static_assert(__is_convertible(const I32&, int));
struct I33 { int n; explicit operator int() const = delete; operator long long() const noexcept { return n; } };
static_assert(!__is_constructible(int, I33));
static_assert(__is_convertible(I33, int));
static_assert(__is_constructible(short, I33));
struct I34 { int n; explicit operator int() const; operator long long() const = delete; };
static_assert(__is_constructible(int, I34));
static_assert(!__is_constructible(short, I34));
struct Two { operator long() const; operator short() const; };
static_assert(!__is_constructible(long long, Two));
static_assert(__is_constructible(long, Two));
static_assert(__is_constructible(short, Two));
static_assert(__is_constructible(bool, Two) == false);
struct Pr { private: operator int(); };
static_assert(!__is_constructible(int, Pr));
static_assert(!__is_constructible(long, Pr));
struct T1 { template<class T> operator T() const; };
static_assert(__is_constructible(int, T1));
static_assert(__is_constructible(int*, T1));
struct T2 { template<class T> explicit operator T() const = delete; operator int() const; };
static_assert(__is_constructible(int, T2));
static_assert(!__is_constructible(short, T2));
static_assert(__is_convertible(T2, short));
struct Eb { explicit operator bool() const; };
static_assert(__is_constructible(bool, Eb));
static_assert(!__is_constructible(int, Eb));
struct Rq { operator int() &; operator int() const&& = delete; };
static_assert(__is_constructible(int, Rq&));
static_assert(!__is_constructible(int, Rq));
enum class SE { a }; struct Es { operator SE() const; explicit operator int() const; };
static_assert(__is_constructible(SE, Es));
static_assert(__is_constructible(int, Es));
static_assert(!__is_constructible(long, Es));
}

namespace operators_of_a_private_base {
template<class T> struct bi { bi& operator>>(int&); bi& operator>>(long&); }; struct bj { bj& operator>>(int&); bj& operator>>(long&); };
template<class T, class A, class=void> constexpr bool ex = false; template<class T, class A> constexpr bool ex<T, A, void_t<decltype(dv<T>() >> dv<A>())>> = true;
struct Q2 : private bi<char> {}; Q2& operator>>(Q2&, int&);
struct Q3 : private bj {}; Q3& operator>>(Q3&, int&);
template<class S, class T, class = typename eif<__is_convertible_to(S*, bi<char>*)>::type> S&& operator>>(S&&, T&&);
static_assert(!ex<Q2, int&>);
static_assert(!ex<Q3, int&>);
struct Q5 : private bj {}; Q5& operator>>(Q5&, int&);
struct Q6 : private bj {};
static_assert(!ex<Q5, int&>);
static_assert(!ex<Q6, int&>);
}

namespace calls_through_a_pointer_a_class_converts_to {
template<class R, class... A> struct res;
template<class F, class = void> struct inv1 { static constexpr bool v = false; };
template<class F, class... A> struct sig {};
template<class F, class A, class = void> struct has { static constexpr bool v = false; };
template<class F, class A> struct has<F, A, void_t<decltype(dv<F>()(dv<A>()))>> { static constexpr bool v = true; };
template<class F, class A, class = void> struct has2 { static constexpr bool v = false; };
template<class F, class A> struct has2<F, A, void_t<decltype(static_cast<F&&>(dv<F>())(static_cast<A&&>(dv<A>())))>> { static constexpr bool v = true; };
using FP = int (*)(int);
struct Conv { operator FP(); };
struct Oink { operator FP() &; }; struct Okay { operator int(); }; struct MU { operator Okay(); }; struct In { private: operator int(); }; struct Am { operator long(); operator long long(); }; struct Ex { explicit operator int(); };
static_assert(has<Conv, int>::v);
static_assert(has<Conv, Okay>::v);
static_assert(!has<Conv, MU>::v);
static_assert(!has<Conv, In>::v);
static_assert(!has<Conv, Am>::v);
static_assert(!has<Conv, Ex>::v);
static_assert(!has<Oink, int>::v);
static_assert(!has<const Oink&, int>::v);
struct X {}; class ID : private X {}; struct D1 : X {}; struct D2 : X {}; struct AD : D1, D2 {};
struct Ptr { X& operator*(); }; class IPtr { X& operator*(); }; struct APtr { template<class = void> X& operator*(); template<int = 0> X& operator*(); }; struct OPtr { X& operator*() &; };
using PMD = int X::*; using PMF = int (X::*)(int);
template<class T, class = void> struct pd { static constexpr bool v = false; }; template<class T> struct pd<T, void_t<decltype(dv<T>().*dv<PMD>())>> { static constexpr bool v = true; };
template<class T, class = void> struct pp { static constexpr bool v = false; }; template<class T> struct pp<T, void_t<decltype((*dv<T>()).*dv<PMD>())>> { static constexpr bool v = true; };
template<class T, class = void> struct pf { static constexpr bool v = false; }; template<class T> struct pf<T, void_t<decltype((dv<T>().*dv<PMF>())(1))>> { static constexpr bool v = true; };
static_assert(pd<X>::v);
static_assert(pf<X>::v);
static_assert(pp<X*>::v);
static_assert(pp<Ptr>::v);
static_assert(!pd<ID>::v);
static_assert(!pd<AD>::v);
static_assert(!pp<ID*>::v);
static_assert(!pp<AD*>::v);
static_assert(!pp<IPtr>::v);
static_assert(!pp<APtr>::v);
static_assert(!pp<OPtr>::v);
static_assert(!pp<const OPtr&>::v);
static_assert(!pf<ID>::v);
static_assert(!pf<AD>::v);
}

namespace class_templates_nothing_deduces {
template<class T> struct dl { constexpr dl() noexcept = default; }; template<class D, class R> using en = typename eif<__is_constructible(D), R>::type;
template<class T, class D = dl<T>> struct up { template<class D2 = D, en<D2, int> = 0> up(); explicit up(T*) noexcept; up(up&&); }; template<class T, class D> struct up<T[], D> { template<class D2 = D, en<D2, int> = 0> up(); };
struct ft { static constexpr bool value = false; }; struct tt { static constexpr bool value = true; };
template <typename Void, template <typename...> class C, typename... A> struct H : ft {};
template <template <typename...> class C, typename... A> struct H<void_t<decltype(C(dv<A>()...))>, C, A...> : tt {};
static_assert(!H<void, up>::value);
template<template<class...> class T, class = void> constexpr bool cv = false; template<template<class...> class T> constexpr bool cv<T, void_t<decltype(T{})>> = true;
static_assert(!cv<up>);
template<class T> struct sm { template<class U = int> sm(); };
static_assert(!H<void, sm>::value);
static_assert(!cv<sm>);
template<class T = char> struct sd { template<class U = int> sd(); };
static_assert(H<void, sd>::value);
static_assert(cv<sd>);
}

namespace operands_whose_making_may_throw {
struct SV { constexpr SV() noexcept {} constexpr SV(const char*) noexcept; SV(const SV&) noexcept = default; };
template<class T> struct ti { using type = T; };
template<class T> struct bsv { bsv() noexcept; bsv(const bsv&) noexcept = default; }; template<class T> bool operator==(bsv<T>, typename ti<bsv<T>>::type) noexcept; template<class T> bool operator<(typename ti<bsv<T>>::type, bsv<T>) noexcept;
using sv = bsv<char>;
struct C1 { operator sv(); }; struct C2 { operator sv() noexcept; }; struct C3 { operator sv() && noexcept; operator sv() const&; }; struct C4 { operator sv() &&; operator sv() const& noexcept; };
static_assert(!noexcept(sv{} == C1{}));
static_assert(noexcept(sv{} == C2{}));
static_assert(noexcept(sv{} == C3{}));
static_assert(!noexcept(sv{} == C4{}));
static_assert(!noexcept(C1{} < sv{}));
static_assert(noexcept(C2{} < sv{}));
static_assert(!noexcept(C1{} == sv{}));
static_assert(noexcept(C2{} == sv{}));
struct N { N(int); N(char) noexcept; friend bool operator+(const N&, const N&) noexcept; }; extern N n;
static_assert(!noexcept(n + 1));
static_assert(noexcept(n + 'a'));
static_assert(noexcept(n + n));
struct T { T(const T&); friend bool operator+(T, int) noexcept; friend bool operator-(const T&, int) noexcept; }; extern T t;
static_assert(!noexcept(t + 1));
static_assert(noexcept(t - 1));
}

namespace objects_made_that_may_throw {
struct N { N(int); N(char) noexcept; }; struct M { M(int) noexcept; };
static_assert(!__is_nothrow_constructible(const N&, int));
static_assert(__is_nothrow_constructible(const M&, int));
static_assert(__is_nothrow_constructible(const N&, char));
struct SV { SV() noexcept; SV(const SV&) noexcept = default; }; struct C5 { operator SV(); }; struct C6 { operator SV() noexcept; };
static_assert(!__is_nothrow_constructible(SV, C5));
static_assert(__is_nothrow_constructible(SV, C6));
using FN = int(*)(int) noexcept; using FT = int(*)(int); struct S1 { operator FN() noexcept; }; struct S2 { operator FT() noexcept; }; struct S3 { operator FN(); };
static_assert(noexcept(dv<S1>()(1)));
static_assert(!noexcept(dv<S2>()(1)));
static_assert(!noexcept(dv<S3>()(1)));
}

static_assert(overloads_asked_at_namespace_scope::e1(0) == 2);  // error

// (What follows is only not to be called an error: the answers are not all certain.)
namespace bit_casts_that_are_no_constants {
union U1 { int a; float b; }; union U2 { float a; int b; }; struct H { U1 u; }; struct Mf { void f(); void g(); int d; }; struct PM { void (Mf::*p)(); }; struct PI { long long a; };
template<class To, class From> constexpr To bc(const From& f) noexcept { return __builtin_bit_cast(To, f); }
template <int zero = 0, int = ((void) bc<U1>(U2{}), zero)> constexpr bool c1(int) { return true; } constexpr bool c1(long) { return false; }
static_assert(!c1(0));
template <int zero = 0, int = ((void) bc<float*>(nullptr), zero)> constexpr bool c2(int) { return true; } constexpr bool c2(long) { return false; }
static_assert(!c2(0));
template <int zero = 0, int = ((void) bc<void (Mf::*)()>(&Mf::g), zero)> constexpr bool c3(int) { return true; } constexpr bool c3(long) { return false; }
static_assert(!c3(0));
template <int zero = 0, int = ((void) bc<PI>(PM{}), zero)> constexpr bool c4(int) { return true; } constexpr bool c4(long) { return false; }
static_assert(!c4(0));
template <int zero = 0, int = ((void) bc<int>(1.f), zero)> constexpr bool c5(int) { return true; } constexpr bool c5(long) { return false; }
static_assert(c5(0));
}

namespace ambiguous_calls {
struct AF { int operator()(long); int operator()(long long); };
template<class F> constexpr bool r1 = requires(F f) { f(1); };
static_assert(!r1<AF>);
template<class F> concept r2 = requires(F f) { f(1); };
static_assert(!r2<AF>);
template<class F, class = void> constexpr bool i1 = false; template<class F> constexpr bool i1<F, void_t<decltype(dv<F>()(1))>> = true;
static_assert(!i1<AF>);
template<class F, class = void> struct i2 { static constexpr bool v = false; }; template<class F> struct i2<F, void_t<decltype(dv<F>()(1))>> { static constexpr bool v = true; };
static_assert(!i2<AF>::v);
template<class F> constexpr bool g1(decltype(dv<F>()(1))*) { return true; } template<class F> constexpr bool g1(...) { return false; }
static_assert(!g1<AF>(nullptr));
struct M { int f(long); int f(long long); };
template<class F> constexpr bool g2(decltype(dv<F>().f(1))*) { return true; } template<class F> constexpr bool g2(...) { return false; }
static_assert(!g2<M>(nullptr));
int h(long); int h(long long);
template<class F> constexpr bool g3(decltype(h(dv<F>()))*) { return true; } template<class F> constexpr bool g3(...) { return false; }
static_assert(!g3<int>(nullptr));
}
