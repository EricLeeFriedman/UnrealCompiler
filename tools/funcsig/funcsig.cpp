// What cl.exe calls a function, in __FUNCSIG__, __FUNCTION__ and __FUNCDNAME__: the MSVC names
// workflow compiles and runs this, and the log is what ucc's spellings are checked against.
#include <stdio.h>

#define SAY() printf("%s | %s | %s\n", __FUNCSIG__, __FUNCTION__, __FUNCDNAME__)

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
    return 0;
}
