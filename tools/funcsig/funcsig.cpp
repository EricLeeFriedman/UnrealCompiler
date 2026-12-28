// What cl.exe calls a function, in __FUNCSIG__, __FUNCTION__ and __FUNCDNAME__: the MSVC names
// workflow compiles and runs this, and the log is what jcc's __FUNCTION__ is checked against.
// (Its __FUNCSIG__ is spelled as clang-cl has it, not as here.)
#include <stdio.h>

#define SAY() printf("%s | %s | %s | %s | %ls\n", __FUNCSIG__, __FUNCTION__, __FUNCDNAME__, __func__, L"" __FUNCTION__)

struct S {};
class C {};
union U { int i; };
enum E { e0, e1 };
enum class F { f0 };

namespace N {
struct T {
    void m(int) const { SAY(); }
    static int s() { SAY(); return 0; }
    virtual void v(S&) { SAY(); }
    T& operator+=(const T&) { SAY(); return *this; }
    bool operator==(const T&) const { SAY(); return true; }
    void operator()(int) { SAY(); }
    int operator[](int) { SAY(); return 0; }
    operator int() const { SAY(); return 0; }
    void volatile_m() volatile { SAY(); }
    void ref_m() && { SAY(); }
};
template <class X> struct W {
    W() { SAY(); }
    ~W() { SAY(); }
    void f(X*) { SAY(); }
    template <class Y> void g(Y) { SAY(); }
};
}

namespace {
void anon(float&&) { SAY(); }
struct Hidden {};
}

void plain(int a, const char* b, unsigned long long c, S s, ...) { SAY(); }
void none() { SAY(); }
int* pointers(const int* const, volatile char*, void (*)(int), int (&)[3], S&&, decltype(nullptr)) { SAY(); return nullptr; }
void builtins(bool, char, signed char, unsigned char, wchar_t, char8_t, char16_t, char32_t, short, unsigned short, unsigned, long, unsigned long, long long, float, double, long double) { SAY(); }
void members(int S::*, void (N::T::*)(int) const) { SAY(); }
static void internal() noexcept { SAY(); }
__forceinline void __vectorcall vec(float) { SAY(); }
void __stdcall std_call() { SAY(); }

template <class T> void k(T) { SAY(); }
template <class T> struct Def {};
template <class T, class A = Def<T>> struct Box {};
template <int I> void value() { SAY(); }
template <auto V> void any_value() { SAY(); }
template <bool B, char Ch> void flags() { SAY(); }
template <class... Ts> void pack(Ts...) { SAY(); }
template <class T, int... Is> void pack_values() { SAY(); }
template <template <class> class TT> void template_template() { SAY(); }
template <class T> T result() { SAY(); return T(); }
int global;

namespace M {
inline namespace v1 {
struct Ops {
    void operator<<(int) { SAY(); }
    void operator-() { SAY(); }
    void operator!() const { SAY(); }
    Ops* operator->() { SAY(); return this; }
    void operator,(int) { SAY(); }
    void operator++(int) { SAY(); }
    void* operator new(decltype(sizeof(0))) { SAY(); static char at[64]; return at; }
    void operator delete(void*) { SAY(); }
    operator S*() { SAY(); return nullptr; }
    operator const char*() const { SAY(); return ""; }
    operator N::W<int>() { SAY(); return {}; }
    template <class T> operator T&() { SAY(); static T t; return t; }
    static void in_lambda() { auto f = [] { SAY(); }; f(); auto g = [](int) { auto h = [] { SAY(); }; h(); }; g(1); }
    void member_lambda() { [this] { SAY(); }(); }
};
}
template <class T> struct Outer {
    struct Inner {
        void f() { SAY(); }
        template <class U> struct Deep { void g() { SAY(); } };
    };
    template <class U> static void h(U) { [] { SAY(); }(); }
};
template <> struct Outer<char> { void special() { SAY(); } };
template <class T> struct Outer<T*> { void partial() { SAY(); } };
template <class T> void in_template() { [] { SAY(); }(); }
}
extern "C" void c_linkage() { SAY(); }
struct { void unnamed_member() { SAY(); } } unnamed_object;
void local_class() {
    struct Local { void f() { SAY(); } };
    Local().f();
}
auto namespace_lambda = [] { SAY(); };
struct WithInit { int x = [] { SAY(); return 1; }(); };


namespace R {
int number;
decltype(auto) by_value() { SAY(); return 1; }
decltype(auto) by_reference() { SAY(); return (number); }
auto trailing() -> int { SAY(); return 0; }
auto* star() { SAY(); return &number; }
const auto& const_reference() { SAY(); return number; }
void auto_parameter(auto) { SAY(); }
void auto_const(auto const& x, auto* y) { SAY(); }
struct Deduced {
    decltype(auto) member() { SAY(); return number; }
    auto plain() const { SAY(); return 1.5; }
};
}
void deduced() {
    R::by_value();
    R::by_reference();
    R::trailing();
    R::star();
    R::const_reference();
    R::auto_parameter(1);
    R::auto_const(1, &R::number);
    R::Deduced().member();
    R::Deduced().plain();
}

void more() {
    M::Ops o;
    o << 1;
    -o;
    !o;
    o->member_lambda();
    o, 1;
    o++;
    delete new M::Ops;
    (void)static_cast<S*>(o);
    (void)static_cast<const char*>(o);
    (void)static_cast<N::W<int>>(o);
    (void)static_cast<int&>(o);
    M::Ops::in_lambda();
    M::Outer<int>::Inner().f();
    M::Outer<int>::Inner::Deep<S>().g();
    M::Outer<S>::h(1);
    M::Outer<char>().special();
    M::Outer<int*>().partial();
    M::in_template<S>();
    c_linkage();
    unnamed_object.unnamed_member();
    local_class();
    namespace_lambda();
    WithInit w;
    (void)w;
}

int main() {
    N::T t;
    t.m(1);
    N::T::s();
    S s;
    t.v(s);
    t += t;
    t == t;
    t(1);
    t[1];
    (void)static_cast<int>(t);
    t.volatile_m();
    N::T().ref_m();
    {
        N::W<S> w;
        w.f(nullptr);
        w.g(1);
    }
    N::W<N::W<int>> nested;
    anon(1.f);
    plain(1, "", 2, S());
    none();
    int array[3] = {};
    pointers(nullptr, nullptr, nullptr, array, S(), nullptr);
    builtins(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    members(nullptr, nullptr);
    internal();
    vec(1.f);
    std_call();
    k(S{});
    k(C{});
    k(U{});
    k(e0);
    k(F::f0);
    k(1);
    k(1u);
    k(1ll);
    k((const int*)nullptr);
    k(&none);
    k(N::W<S>{});
    k(Box<int>{});
    k(Box<Box<S>>{});
    k(Hidden{});
    k(nullptr);
    value<5>();
    value<-1>();
    any_value<5u>();
    any_value<'a'>();
    any_value<true>();
    any_value<e1>();
    any_value<F::f0>();
    any_value<&global>();
    any_value<nullptr>();
    flags<false, 'x'>();
    pack();
    pack(1, S{}, 2.0);
    pack_values<int>();
    pack_values<S, 1, 2, 3>();
    template_template<Def>();
    result<const char*>();
    result<S>();
    auto lambda = [](int) { SAY(); };
    lambda(1);
    auto generic = [](auto) { SAY(); };
    generic(S{});
    [] { [] { SAY(); }(); }();
    more();
    deduced();
    return 0;
}
