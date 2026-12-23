// A static_assert whose condition is false is an error; one whose condition holds, or that is not judged, is not.
namespace part_1 {
template<class T> T&& dv() noexcept; template<class T> T dvv();
struct S1 { volatile int n; constexpr S1() : n{} {} };
struct from_int { from_int(int); }; struct from_charp { from_charp(const char *); }; struct to_int { operator int(); };
typedef int Fn(char); typedef char Arr[10]; enum E { XE };
static_assert(__is_convertible(int, from_int));
static_assert(!(__is_convertible(int, from_int)));  // error
static_assert(!__is_convertible(int, from_charp));
static_assert(!(!__is_convertible(int, from_charp)));  // error
static_assert(__is_convertible(to_int, int));
static_assert(!(__is_convertible(to_int, int)));  // error
static_assert(__is_convertible(to_int, int&&));
static_assert(!(__is_convertible(to_int, int&&)));  // error
static_assert(!__is_convertible(to_int, int&));
static_assert(!(!__is_convertible(to_int, int&)));  // error
static_assert(!__is_convertible(int, int*));
static_assert(!(!__is_convertible(int, int*)));  // error
class Private { operator int() const; };
static_assert(!__is_convertible(Private, int));
static_assert(!__is_constructible(int, Private));
struct A2 { A2(int); };
template<class T> char* nw(decltype(::new T, 0)); template<class> char nw(...);
static_assert(sizeof(nw<A2>(0)) == 1);
static_assert(sizeof(nw<Private>(0)) == 8);
static_assert(!(sizeof(nw<Private>(0)) == 8));  // error
template<class T, class... A> char* nx(decltype(::new T(dv<A>()...), 0)); template<class, class...> char nx(...);
static_assert(sizeof(nx<A2, int>(0)) == 8);
static_assert(!(sizeof(nx<A2, int>(0)) == 8));  // error
static_assert(sizeof(nx<A2, int, int>(0)) == 1);
static_assert(!(sizeof(nx<A2, int, int>(0)) == 1));  // error
static_assert(sizeof(nx<A2>(0)) == 1);
struct Bx {};
static_assert(sizeof(nx<Bx>(0)) == 8);
static_assert(!(sizeof(nx<Bx>(0)) == 8));  // error
static_assert(sizeof(nx<int>(0)) == 8);
static_assert(!(sizeof(nx<int>(0)) == 8));  // error
struct B0{}; struct D0 : private B0 {}; struct D1 : B0 {};
template<class F, class T, class = decltype(static_cast<T>(dvv<F>()))> char* st(int); template<class, class> char st(...);
static_assert(sizeof(st<B0&, D0&>(0)) == 1);
static_assert(sizeof(st<B0*, D0*>(0)) == 1);
static_assert(sizeof(st<B0*, D1*>(0)) == 8);
static_assert(sizeof(st<D0*, B0*>(0)) == 1);
static_assert(sizeof(st<D0&, B0&>(0)) == 1);
static_assert(sizeof(st<D1&, B0&>(0)) == 8);
static_assert(!(sizeof(st<D1&, B0&>(0)) == 8));  // error
template<class T, class F, class = decltype(T{dvv<F>()})> char* br(int); template<class, class> char br(...);
static_assert(sizeof(br<B0, D0>(0)) == 1);
static_assert(sizeof(br<D0, B0>(0)) == 1);
static_assert(sizeof(br<B0*, D0*>(0)) == 1);
static_assert(sizeof(br<D0*, B0*>(0)) == 1);
static_assert(sizeof(br<B0*, D1*>(0)) == 8);
static_assert(!(sizeof(br<B0*, D1*>(0)) == 8));  // error
static_assert(!__is_convertible(D0*, B0*));
static_assert(!__is_convertible(D0&, B0&));
static_assert(!(!__is_convertible(D0&, B0&)));  // error
static_assert(!__is_convertible(D0, B0));
static_assert(!(!__is_convertible(D0, B0)));  // error
template <class To> void rq(To); template <class F, class T, class = decltype(rq<T>({dvv<F>()}))> char* lc(int); template <class, class> char lc(...);
static_assert(sizeof(lc<double, int>(0)) == 1);
static_assert(sizeof(lc<int, double>(0)) == 1);
static_assert(sizeof(lc<int, long long>(0)) == 8);
}  // namespace part_1
namespace part_2 {
constexpr unsigned foo (unsigned x, unsigned y) { return x > y ? x : y; }
template <typename, typename> struct A; template <auto ...> struct B;
template <auto S, auto ... T, auto U, auto ... V> struct A <B <S, T...>, B <U, V...>> {
  enum : unsigned { u = foo (sizeof (S), sizeof (U)), v = A <B <T...>, B <V...>>::w, w = foo (u, v) }; };
template <> struct A <B <>, B <>> { enum : unsigned { w = 0 }; };
static_assert(A<B<1>,B<2>>::w == 4);
static_assert(!(A<B<1>,B<2>>::w == 4));  // error
static_assert(A<B<1>,B<2>>::u == 4);
static_assert(!(A<B<1>,B<2>>::u == 4));  // error
static_assert(A<B<1>,B<2>>::v == 0);
static_assert(!(A<B<1>,B<2>>::v == 0));  // error
static_assert(A<B<1,'a'>,B<2,'b'>>::v == 1);
static_assert(!(A<B<1,'a'>,B<2,'b'>>::v == 1));  // error
static_assert(A<B<1,2>,B<2,3>>::w == 4);
static_assert(!(A<B<1,2>,B<2,3>>::w == 4));  // error
template<auto S> struct C { enum : unsigned { u = sizeof(S), v = foo(sizeof(S), 1), w = foo(u, v), x = foo(v, u) }; };
static_assert(C<1>::u == 4);
static_assert(!(C<1>::u == 4));  // error
static_assert(C<1>::v == 4);
static_assert(!(C<1>::v == 4));  // error
static_assert(C<1>::w == 4);
static_assert(!(C<1>::w == 4));  // error
static_assert(C<1>::x == 4);
static_assert(!(C<1>::x == 4));  // error
struct Ba {}; struct Un {}; struct De : Ba {}; struct Dm { Ba b; }; struct Dn { int b; };
static_assert(!__is_constructible(De, Un));
static_assert(!(!__is_constructible(De, Un)));  // error
static_assert(!__is_constructible(Dm, Un));
static_assert(!(!__is_constructible(Dm, Un)));  // error
static_assert(!__is_constructible(Dn, Un));
static_assert(!(!__is_constructible(Dn, Un)));  // error
static_assert(__is_constructible(De, Ba));
static_assert(!(__is_constructible(De, Ba)));  // error
struct Ab { virtual void f() = 0; };
static_assert(!__is_convertible(Ab, Ab));
static_assert(!(!__is_convertible(Ab, Ab)));  // error
static_assert(!__is_convertible(Ab&, Ab));
static_assert(!(!__is_convertible(Ab&, Ab)));  // error
static_assert(__is_convertible(Ab&, Ab&));
static_assert(!(__is_convertible(Ab&, Ab&)));  // error
struct Vo { volatile int n; }; struct Wo { Vo v; }; struct Xo : Vo {}; struct Yo { volatile int n; constexpr Yo() : n{} {} };
static_assert(!__is_literal_type(Vo));
static_assert(!(!__is_literal_type(Vo)));  // error
static_assert(!__is_literal_type(Wo));
static_assert(!(!__is_literal_type(Wo)));  // error
static_assert(!__is_literal_type(Xo));
static_assert(!(!__is_literal_type(Xo)));  // error
static_assert(!__is_literal_type(Yo));
static_assert(!(!__is_literal_type(Yo)));  // error
}  // namespace part_2
namespace part_3 {
struct S1{ S1(S1&&) noexcept(false); }; struct S2{ S2(S2&&) noexcept(false) = default; }; struct S3{ S3(S3&&) noexcept(false){} }; struct S4{ S4(S4&&) = default; };
static_assert(!__is_nothrow_constructible(S1, S1));
static_assert(!(!__is_nothrow_constructible(S1, S1)));  // error
static_assert(!__is_nothrow_constructible(S2, S2));
static_assert(!(!__is_nothrow_constructible(S2, S2)));  // error
static_assert(!__is_nothrow_constructible(S3, S3));
static_assert(!(!__is_nothrow_constructible(S3, S3)));  // error
static_assert( __is_nothrow_constructible(S4, S4));
static_assert(!( __is_nothrow_constructible(S4, S4)));  // error
struct S5 { S5(const S5&) = default; S5() = default; ~S5(); };
static_assert(__is_nothrow_constructible(S5, S5));
static_assert(!(__is_nothrow_constructible(S5, S5)));  // error
static_assert(__is_nothrow_constructible(S5, const S5&));
static_assert(!(__is_nothrow_constructible(S5, const S5&)));  // error
static_assert(__is_nothrow_constructible(S5));
static_assert(!(__is_nothrow_constructible(S5)));  // error
struct S6 { S1 m; S6(S6&&) = default; };
static_assert(!__is_nothrow_constructible(S6, S6));
static_assert(!(!__is_nothrow_constructible(S6, S6)));  // error
}  // namespace part_3
namespace part_4 {
struct A { virtual void a(); }; struct B : A {}; struct C : B {}; struct D : C {}; constexpr D d; constexpr B b;
static_assert(dynamic_cast<D*>((A*)&b) == nullptr);
static_assert(dynamic_cast<const D*>((const A*)&d) == &d);
}  // namespace part_4
namespace part_5 {
struct S2{ S2(S2&&) noexcept(false) = default; };
static_assert(!__is_nothrow_constructible(S2, S2));
static_assert(!(!__is_nothrow_constructible(S2, S2)));  // error
static_assert(!__is_nothrow_constructible(S2, S2&&));
static_assert(!(!__is_nothrow_constructible(S2, S2&&)));  // error
struct S3{ S3(S3&&) noexcept(false) = default; int x; };
static_assert(!__is_nothrow_constructible(S3, S3));
static_assert(!(!__is_nothrow_constructible(S3, S3)));  // error
struct S4{ S4(const S4&) noexcept(false) = default; };
static_assert(!__is_nothrow_constructible(S4, const S4&));
static_assert(!(!__is_nothrow_constructible(S4, const S4&)));  // error
struct S5{ S5() noexcept(false) = default; };
static_assert(!__is_nothrow_constructible(S5));
static_assert(!(!__is_nothrow_constructible(S5)));  // error
}  // namespace part_5
namespace part_6 {
struct C {}; struct A {}; struct Test { Test(A, A); explicit Test(C, C); }; template<class T> struct In { In(T); }; template<class T> T&& dv() noexcept;
template<class T, class... F> auto t(int) -> decltype(In<T>({dv<F>()...}), char()); template<class, class...> long long t(...);
static_assert(sizeof(t<Test, A, A>(0)) == 1);
static_assert(sizeof(t<Test, C, C>(0)) == 8);
void f(Test); template<class F> auto u(int) -> decltype(f({F(), F()}), char()); template<class F> long long u(...);
static_assert(sizeof(u<A>(0)) == 1);
static_assert(!(sizeof(u<A>(0)) == 1));  // error
static_assert(sizeof(u<C>(0)) == 8);
}  // namespace part_6
namespace part_7 {
struct C {}; struct A {}; struct Test { Test(A, A); explicit Test(C, C); }; template<class T> struct In { In(T); }; template<class T> T&& dv() noexcept; struct It { It(Test); };
void f(Test); template<class T> void g(T);
template<class F> auto t1(int) -> decltype(In<Test>({F(), F()}), char()); template<class> long long t1(...);
static_assert(sizeof(t1<A>(0)) == 1);
template<class... F> auto t2(int) -> decltype(f({F()...}), char()); template<class...> long long t2(...);
static_assert(sizeof(t2<A, A>(0)) == 1);
static_assert(!(sizeof(t2<A, A>(0)) == 1));  // error
template<class F> auto t3(int) -> decltype(It({F(), F()}), char()); template<class> long long t3(...);
static_assert(sizeof(t3<A>(0)) == 1);
template<class F> auto t4(int) -> decltype(g<Test>({F(), F()}), char()); template<class> long long t4(...);
static_assert(sizeof(t4<A>(0)) == 1);
static_assert(!(sizeof(t4<A>(0)) == 1));  // error
static_assert(sizeof(t4<C>(0)) == 8);
static_assert(sizeof(t3<C>(0)) == 8);
}  // namespace part_7
namespace part_8 {
struct A {}; struct Test { Test(A, A); }; struct It { It(Test); }; struct Iu { Iu(Test); Iu(const Iu&) = delete; };
static_assert(sizeof(It({A(), A()})) == 1);
static_assert(!(sizeof(It({A(), A()})) == 1));  // error
template<class F> auto t3(int) -> decltype(Iu({F(), F()}), char()); template<class> long long t3(...);
static_assert(sizeof(t3<A>(0)) == 1);
template<class F> auto t4(int) -> decltype(new It({F(), F()}), char()); template<class> long long t4(...);
static_assert(sizeof(t4<A>(0)) == 1);
static_assert(!(sizeof(t4<A>(0)) == 1));  // error
struct T1 { T1(A); }; struct Iw { Iw(T1); };
template<class F> auto t5(int) -> decltype(Iw({F()}), char()); template<class> long long t5(...);
struct Ag { int a, b; }; struct Ix { Ix(Ag); };
template<class F> auto t6(int) -> decltype(Ix({F(), F()}), char()); template<class> long long t6(...);
static_assert(sizeof(t6<int>(0)) == 1);
It x({A(), A()}); int n = sizeof(x);
}  // namespace part_8
namespace part_9 {
struct Order { int v; constexpr explicit Order(int x) : v(x) {} }; struct Plain { int v; };
template<class T> concept C = requires(const T& t) { static_cast<Order>(t); };
template<class T> concept D = requires(const T& t) { Order(t); };
}  // namespace part_9
namespace part_10 {
struct Opaque; template <class T> struct Holds { T t; };
struct Good { struct Nested { int b; } a; }; struct Bad { Holds<Opaque> a(); };
template <class T> constexpr auto f(T t) -> decltype((t.a.b, true)) { return true; }
constexpr bool f(...) { return false; }
static_assert(f(Good{}));
static_assert(!f(Good{}));  // error
static_assert(!f(Bad{}));
struct Quiet { Quiet(int, int) throw(); }; struct Loud { Loud(int, int); };
static_assert(noexcept(Quiet(0, 0)));
static_assert(!noexcept(Quiet(0, 0)));  // error
static_assert(!noexcept(Loud(0, 0)));
template <class T> T&& declval();
struct Pure { virtual ~Pure() = 0; };
template <class T, class... A> char made(decltype(T(declval<A>()...), 0));
template <class, class...> char (&made(...))[2];
static_assert(sizeof(made<Pure>(0)) == 2);
static_assert(sizeof(made<Pure, int, int>(0)) == 2);
static_assert(sizeof(made<Quiet, int, int>(0)) == 1);
}  // namespace part_10
