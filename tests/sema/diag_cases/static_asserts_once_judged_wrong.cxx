// Conditions of static_assert that were judged wrong, each true as clang has it: _Generic, "const auto*" outside functions, attributes and
// destructors that say nothing about throwing, constrained special members, alignments of members, and aggregates in parentheses.
template <class A, class B> constexpr bool same = false;
template <class A> constexpr bool same<A, A> = true;
namespace generic {
template <class T, class U = void*> struct G { enum { id = _Generic(T{}, int: 1, float: 2, U: 3) }; };
static_assert(G<int>::id == 1); static_assert(G<float>::id == 2); static_assert(G<double, double>::id == 3);
template <class T> constexpr int v = _Generic(T{}, int: 1, float: 2, default: 3);
static_assert(v<int> == 1); static_assert(v<float> == 2); static_assert(v<char> == 3);
struct T { int i; };
void f(const int i, const T t) { static_assert(_Generic(t, T: 1, const T: 2, default: 3) == 2); static_assert(_Generic(i, const int: 1, int: 4, default: 5) == 4); }
static_assert(_Generic(const int, int: 1, const int: 2) == 2);
static_assert(_Generic(float(), float: 1, float(): 2, default: 3) == 2);
template <class... Ts> constexpr int sum = ((_Generic(Ts{}, int: 1, float: 2, default: 3) * 10) + ... + 0); static_assert(sum<int, float, char> == 60);
int x; static_assert(__is_lvalue_expr((void)x, x)); static_assert(__is_rvalue_expr((void)x, 1));
}
namespace pointers {
int x1=5; struct A{int m; void f();}; 
const auto *v1=&x1; static_assert(::same<decltype(v1),const int*>);
auto const *v2=&x1; static_assert(::same<decltype(v2),const int*>);
const auto *const v3=&x1; static_assert(::same<decltype(v3),const int*const>);
volatile auto *v4=&x1; static_assert(::same<decltype(v4),volatile int*>);
const auto &v5=x1; static_assert(::same<decltype(v5),const int&>);
const auto **v6=(const int**)nullptr; static_assert(::same<decltype(v6),const int**>);
auto *v7=&x1; static_assert(::same<decltype(v7),int*>);
const auto *v8=(const int*)&x1; static_assert(::same<decltype(v8),const int*>);
int gi(); int*gp(); const auto *v9=gp(); static_assert(::same<decltype(v9),const int*>);
const auto v10=gp(); static_assert(::same<decltype(v10),int*const>);
const auto *v11="abc"; static_assert(::same<decltype(v11),const char*>);
int arr[3]; const auto *v12=arr; static_assert(::same<decltype(v12),const int*>);
static const auto *v13=new A; static_assert(::same<decltype(v13),const A*>);
inline const auto *v14=&x1; static_assert(::same<decltype(v14),const int*>);
template<class T> const auto *v15=(T*)nullptr; static_assert(::same<decltype(v15<int>),const int*>);
struct S{ static inline const auto *s=&x1; }; static_assert(::same<decltype(S::s),const int*>);
template<class T> struct S2{ static inline const auto *s=(T*)nullptr; }; static_assert(::same<decltype(S2<int>::s),const int*>);
auto A::*v16=&A::m; static_assert(::same<decltype(v16),int A::*>);
namespace N{ const auto *v17=&x1; } static_assert(::same<decltype(N::v17),const int*>);
void f(){ const auto *l=&x1; static_assert(::same<decltype(l),const int*>); static const auto *l2=&x1; static_assert(::same<decltype(l2),const int*>);  const auto *l4=&x1,l5=3; static_assert(::same<decltype(l4),const int*>); static_assert(::same<decltype(l5),const int>); }
constexpr auto *k1=&x1; static_assert(::same<decltype(k1),int*const>);
constexpr auto &k2=x1; static_assert(::same<decltype(k2),int&>);
constexpr const auto *k3=&x1; static_assert(::same<decltype(k3),const int*const>);
constexpr auto &&k4=x1; static_assert(::same<decltype(k4),int&>);
constexpr auto k5=&x1; static_assert(::same<decltype(k5),int*const>);
constexpr auto A::*k6=&A::m; static_assert(::same<decltype(k6),int A::*const>);
const auto A::*k7=&A::m; static_assert(::same<decltype(k7),const int A::*>);
struct S3{ static constexpr auto *s=&x1; static constexpr auto &r=x1; }; static_assert(::same<decltype(S3::s),int*const>);static_assert(::same<decltype(S3::r),int&>);
template<class T> struct S4{ static constexpr auto *s=(T*)nullptr; }; static_assert(::same<decltype(S4<int>::s),int*const>);
template<class T> constexpr auto *k8=(T*)nullptr; static_assert(::same<decltype(k8<int>),int*const>);
void f2(){ static constexpr auto *l=&x1; static_assert(::same<decltype(l),int*const>); constexpr auto &l2=x1; static_assert(::same<decltype(l2),int&>); l2=4; constexpr auto l3="a"; static_assert(::same<decltype(l3),const char*const>); constexpr auto *const*l4=&k1; static_assert(::same<decltype(l4),int*const*const>); }
int gg(int); constexpr auto (*k9)(int)=gg; static_assert(::same<decltype(k9),int(*const)(int)>); auto (*const k10)(int)=gg; static_assert(::same<decltype(k10),int(*const)(int)>);
}
namespace declared {
auto x1=5;
const auto *v1=&x1, u1=6;
const auto *w1=&x1, &w2=u1;
auto *p1=&x1, p2=7;
static_assert(::same<decltype(v1),const int*>);
static_assert(::same<decltype(u1),const int>);
static_assert(::same<decltype(w1),const int*>);
static_assert(::same<decltype(w2),const int&>);
static_assert(::same<decltype(p2),int>);
struct __attribute__((packed)) P{ unsigned a; char c; unsigned d; } p; P* pp;
struct Q{ char x; int y __attribute__((packed)); int z; int b[2]; } q;
static_assert(__alignof__(p.a)==1); static_assert(__alignof__(pp->d)==1);static_assert(__alignof__(p)==1);static_assert(__alignof(p.a)==1);
static_assert(alignof(p.a)==1);
static_assert(__alignof__(q.y)==1);static_assert(__alignof__(q.z)==4);
static_assert(__alignof__(q.b[1])==4);
static_assert(alignof(decltype(p.a))==4);
struct alignas(16) A16{ int a; } a16; static_assert(__alignof__(a16.a)==4);
alignas(32) int g32; static_assert(__alignof__(g32)==32);
struct F{ alignas(8) int m; } f; static_assert(__alignof__(f.m)==8); static_assert(__alignof__(F::m)==8);
}
namespace aligned {
template<class T> struct __attribute__((packed)) TP{ char c; T t; }; TP<int> tp; TP<double>* dp;
static_assert(__alignof__(tp.t)==1 && __alignof__(dp->t)==1);
#pragma pack(push,2)
struct K{ char c; int i; struct { char d; double e; }; union { int u; char v; }; }; 
#pragma pack(pop)
K k; static_assert(__alignof__(k.i)==2); static_assert(__alignof__(k.e)==2); static_assert(__alignof__((k.u))==2); static_assert(__alignof__(k.c)==1);
struct B0{ char q; int w; }; struct D0:B0{ long long z; }; D0 d0; static_assert(__alignof__(d0.w)==4); static_assert(__alignof__(d0.z)==8);
template<class T> int f(TP<T>& r){ static_assert(__alignof__(r.t)==1); return __alignof__(r.t); } int o=f(tp);
struct M{ char c; int m; int g(){ return __alignof__(m)+__alignof__(this->m); } }; int mm=M().g();
struct __attribute__((packed)) M2{ char c; int m; int g(){ return __alignof__(m)+__alignof__(this->m); } }; int mm2=M2().g();
}
namespace constrained {
template<int N> struct C{ C() requires (N==0)=default; C(); };
static_assert(__is_trivial(C<0>)); 
static_assert(!__is_trivial(C<1>)); 
static_assert(__is_trivially_constructible(C<0>)); static_assert(!__is_trivially_constructible(C<1>));
template<int N> struct K{ K& operator=(const K&) requires (N==0)=default; K& operator=(K&); };
static_assert(!__is_trivially_copyable(K<0>)); 
static_assert(!__is_trivially_copyable(K<1>)); 
struct A{ A()=default; template<class...X> A(X&&...) requires (sizeof...(X)>0){} };
struct D:A{}; 
struct B{ B()=default; template<class...X> B(X&&...) requires (sizeof...(X)==0){} };
static_assert(!__is_trivial(A));
static_assert(!__is_trivial(B)); 
static_assert(__is_trivially_constructible(A)); static_assert(__is_trivially_constructible(B));
static_assert(__is_trivially_constructible(D));
struct B1{ B1()=default; template<class...X> B1(X&&...){} };
static_assert(!__is_trivial(B1));
static_assert(__is_trivially_constructible(B1));
template<class T> struct X{ X() requires false=default; }; 
static_assert(!__is_trivial(X<int>)); 
static_assert(!__is_constructible(X<int>));
template<class T> struct S{ S() requires(__is_trivially_constructible(T))=default; S() requires(!__is_trivially_constructible(T)&&__is_constructible(T)){} T t; }; 
static_assert(__is_trivial(S<int>)); 
struct D1{ D1(int); int i; }; 
static_assert(!__is_constructible(S<D1>));
static_assert(!__is_trivial(S<D1>));
struct D2{ D2(); int i; }; 
static_assert(__is_constructible(S<D2>)); static_assert(!__is_trivially_constructible(S<D2>));
template<int N> struct Y{ Y(const Y&) requires (N==0)=default; Y(const Y&){}; ~Y() requires(N==0)=default; ~Y(){} };
static_assert(__is_trivially_copyable(Y<0>)); static_assert(!__is_trivially_copyable(Y<1>)); static_assert(__is_trivially_destructible(Y<0>));static_assert(!__is_trivially_destructible(Y<1>));
}
namespace made {
struct A{ char i; double j; };
static_assert(__is_trivially_constructible(A,char)); static_assert(__is_trivially_constructible(A,char,double)); static_assert(!__is_constructible(A,char,double,int));
struct A1{int a;int b;}; static_assert(__is_constructible(A1,int)); static_assert(__is_trivially_constructible(A1,int)); static_assert(__is_nothrow_constructible(A1,int));
struct N{ N(int); N(const N&); }; struct A2{ N n; int k; }; static_assert(__is_constructible(A2,int,int)); static_assert(!__is_trivially_constructible(A2,int,int)); static_assert(!__is_nothrow_constructible(A2,int));
struct A3{ int k=3; int m; }; static_assert(__is_trivially_constructible(A3,int));
struct A4{ A1 x; int y; }; static_assert(__is_trivially_constructible(A4,A1,int)); static_assert(!__is_constructible(A4,int,int));
struct A5:A1{ int z; }; static_assert(__is_trivially_constructible(A5,A1,int));
struct A6{ A1 x; N n; }; static_assert(!__is_constructible(A6,A1));
struct E2{ E2() noexcept(false)=default; E2(const E2&) noexcept(false)=default; ~E2() noexcept(false)=default; }; E2 mk() noexcept; void tk(E2&&) noexcept; 
static_assert(noexcept(tk(mk())));
struct E3{ ~E3() noexcept(false); }; E3 mk3() noexcept; void tk3(E3&&) noexcept; static_assert(!noexcept(tk3(mk3())));
struct E4{ ~E4() noexcept(false)=default; }; E4 mk4() noexcept; void tk4(E4&&) noexcept; static_assert(noexcept(tk4(mk4())));
static_assert(!noexcept(E2()));
struct E5{ E4 e; }; E5 mk5() noexcept; static_assert(noexcept(mk5()));
}
namespace operators {
struct S; extern S s; struct S{ constexpr S* operator&() const { return nullptr; } int k; }; S s;
constexpr S* q = &s; static_assert(!q);
struct T{ int m; constexpr const int* operator&() const { return &m; } }; constexpr T t{4}; constexpr const int* pt=&t; static_assert(*pt==4);
struct U{}; constexpr int operator&(const U&){ return 7; } constexpr U u; constexpr int k=&u; int arr[&u]; static_assert(&u==7);
constexpr bool g(){ S x{}; S* p=&x; return p==nullptr; } static_assert(g());
}
namespace quiet {
void f() { auto n = []() throw() {}; static_assert(noexcept(n())); auto m = [](int a) throw() -> int { return a; }; static_assert(noexcept(m(1))); static_assert(!noexcept([] {}())); }
__attribute__((nothrow)) void f8() noexcept(false); static_assert(!noexcept(f8()));
__declspec(nothrow) void f9() noexcept(false); static_assert(!noexcept(f9()));
__declspec(nothrow) void f10(); static_assert(noexcept(f10()));
}

// A string in braces for a reference to a longer array of characters.
namespace shorter_strings {
constexpr int second_and_last(const char (&t)[6]) { return t[1] * 10 + t[5]; }
static_assert(second_and_last({"xy"}) == 'y' * 10);
constexpr int moved(char (&&t)[6]) { return t[1]; }
static_assert(moved({"xy"}) == 'y');
constexpr int wide(const wchar_t (&t)[6]) { return t[1]; }
static_assert(wide({L"xy"}) == 'y');
constexpr int bytes(const unsigned char (&t)[6]) { return t[0]; }
static_assert(bytes({"xy"}) == 'x');
constexpr int short_or_number(const char (&t)[3]) { return t[0]; }
constexpr int short_or_number(int) { return 1; }
static_assert(short_or_number({"xy"}) == 'x');
struct FromPointer {
    FromPointer(const char*);
};
int array_or_class(const char (&t)[6]);
long long array_or_class(FromPointer);
static_assert(sizeof(array_or_class({"xy"})) == 4);
}  // namespace shorter_strings

// A trivial destructor is not called, so what it says of throwing does not matter to an expression that makes an object.
namespace trivial_destructors_that_may_throw {
struct D {
    ~D() noexcept(false) = default;
    D() = default;
    D(const D&) = default;
    D(int) noexcept;
};
struct Holds {
    D d;
};
struct Ends {
    D d;
    ~Ends() noexcept(false);
};
template <bool B> struct Told {
    ~Told() noexcept(B) = default;
};
static_assert(noexcept(D()) && noexcept(D{}) && noexcept(D(1)) && noexcept(static_cast<D>(1)) && noexcept(Told<false>()));
static_assert(__is_nothrow_constructible(D) && __is_nothrow_constructible(D, const D&) && __is_nothrow_constructible(D[2]));
static_assert(__is_nothrow_constructible(Holds) && !__is_nothrow_constructible(Ends) && !noexcept(Ends()));
static_assert(!noexcept(static_cast<D*>(nullptr)->~D()));
}  // namespace trivial_destructors_that_may_throw
namespace inherited_constructors {
struct Throws {
    Throws() noexcept(false);
};
struct Base {
    Base(int) noexcept;
    template <typename T> Base(T*) noexcept;
};
struct Member : Base {
    using Base::Base;
    Throws t;
};
struct Beside : Throws, Base {
    using Base::Base;
};
int number();
struct Given : Base {
    using Base::Base;
    int n = number();
};
struct Further : Given {
    using Given::Given;
};
struct Quiet : Base {
    using Base::Base;
    int n = 1;
    Throws* p;
};
static_assert(!noexcept(Member(1)) && !noexcept(Member(static_cast<int*>(nullptr))) && !__is_nothrow_constructible(Member, int));
static_assert(!noexcept(Beside(1)) && !noexcept(Given(1)) && !noexcept(Further(1)));
static_assert(noexcept(Quiet(1)) && noexcept(Quiet{1}) && __is_nothrow_constructible(Quiet, int*));
}  // namespace inherited_constructors
namespace enumerations_of_templates {
template <typename A, typename B> constexpr bool same = false;
template <typename A> constexpr bool same<A, A> = true;
template <typename T> struct X {
    enum Plain { kPlain };
    enum Negative { kNegative = -1 };
    enum Large { kLarge = 0x80000000 };
    enum __attribute__((packed)) Packed { kPacked = 256 };
};
enum Outside { kOutside = 0x80000000 };
static_assert(same<__underlying_type(X<int>::Plain), unsigned> && same<decltype(+X<int>::kPlain), int>);
static_assert(same<__underlying_type(X<int>::Negative), int> && same<__underlying_type(Outside), int>);
static_assert(same<decltype(+X<int>::kLarge), unsigned> && X<int>::kLarge > 0 && kOutside < 0);
static_assert(same<__underlying_type(X<int>::Packed), unsigned short> && same<decltype(+X<int>::kPacked), int>);
}  // namespace enumerations_of_templates
namespace members_without_an_object {
struct Has { constexpr void f() const {} static constexpr void g() {} };
struct Further : Has {};
struct Beside : Has {};
struct Unrelated {
    template <typename U> constexpr int m() const { return requires { U::f(); } + 2 * requires { U::g(); }; }
};
struct Derived : Beside {
    template <typename U> constexpr int m() const { return requires { U::f(); } + 2 * requires { U::g(); }; }
};
template <typename T> struct Of {
    constexpr bool m() const { return requires { T::f(); }; }
};
template <typename T> struct From : T {
    constexpr bool m() const { return requires { T::f(); }; }
    struct Inside { constexpr bool m() const { return requires { T::f(); }; } };
};
static_assert(Unrelated{}.m<Has>() == 2 && Derived{}.m<Has>() == 3 && Derived{}.m<Beside>() == 3);
static_assert(Derived{}.m<Further>() == 2);
static_assert(!Of<Has>{}.m() && From<Has>{}.m() && !From<Has>::Inside{}.m());
}  // namespace members_without_an_object
namespace hidden_bases_to_be_moved_from {
struct B {};
struct D : private B {};
struct One : B {};
struct Two : B {};
struct Both : One, Two {};
template <typename From, typename To> concept Casts = requires(From& d) { static_cast<To>(d); };
static_assert(Casts<D, B&&> && Casts<D, const B&&> && !Casts<D, B&> && !Casts<B, D&&>);
static_assert(Casts<Both, B&&> && !Casts<Both, B&> && !Casts<B, Both&&>);
void moved(D& d) { static_cast<B&&>(d); }
}  // namespace hidden_bases_to_be_moved_from
