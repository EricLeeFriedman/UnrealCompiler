// What "noexcept" and "explicit" take is a constant converted to bool, which 0 and 1 are and 8 is not. What a constraint is made of
// is of type bool itself.
void a1() noexcept(8); // error
void a2() noexcept(nullptr); // error
void a3() noexcept(1.0); // error
int x;
void a4() noexcept(&x); // error
enum E { zero, one, two };
void a5() noexcept(two); // error
enum class S { zero };
void a6() noexcept(S::zero); // error
struct None {};
void a7() noexcept(None{}); // error
void a8() noexcept(-1); // error
void a9() noexcept('a'); // error
void a10() noexcept("s"); // error
void a11() noexcept(sizeof(int)); // error
struct Made {
    void f() noexcept(3) {} // error
    explicit(2) Made(int); // error
    void (*p)() noexcept(5); // error
    friend void g() noexcept(4); // error
};
template <class T> void b1() noexcept(8); // error
template <class T> struct InTemplate {
    void f() noexcept(sizeof(int)); // error
    explicit(3) InTemplate(int); // error
};
auto l1 = []() noexcept(2) {}; // error
auto l2 = [](auto) noexcept(2) {}; // error
using Alias = void() noexcept(2); // error
void (*pointer)() noexcept(5); // error
void takes(void g() noexcept(6)); // error
void block() {
    void (*p)() noexcept(7); // error
}

template <class T> concept C1 = 1; // error
template <class T> concept C2 = sizeof(T); // error
template <class T> concept C3 = 1 && true; // error
template <class T> concept C4 = nullptr; // error
template <class T> concept C5 = requires { requires 1; }; // error
struct Truth { constexpr operator bool() const { return true; } };
template <class T> concept C6 = Truth{}; // error
template <class T> requires 1 void r1(); // error
template <class T> requires (sizeof(T)) void r2(); // error
template <class T> void r3() requires 1; // error

// Right: 0 and 1 of any integer's type, what a class converts to, and what depends on the arguments.
void v1() noexcept(1);
void v2() noexcept(0);
void v3() noexcept(2 - 1);
void v4() noexcept(one);
void v5() noexcept(0x1L);
void v6() noexcept(sizeof(char));
void v7() noexcept((bool)8);
void v8() noexcept(!2);
void v9() noexcept(Truth{});
struct Explicitly { constexpr explicit operator bool() const { return true; } };
void v10() noexcept(Explicitly{});
struct ToOne { constexpr operator int() const { return 1; } };
void v11() noexcept(ToOne{});
bool v12 = noexcept(8);
template <class T> void v13() noexcept(sizeof(T) == 1);
template <class T> void v14() noexcept(T::value);
template <int N> struct Ok { explicit(N) Ok(int); void f() noexcept(N); };
Ok<1> ok(1);
template <class T> concept D1 = !1;
template <class T> concept D2 = sizeof(T) == 4;
template <class T> concept D3 = T::value;
struct HasValue { static constexpr const bool value = true; };
static_assert(D3<HasValue>);
template <class T> concept D4 = D1<T> || (D2<T> && requires(T t) { t + t; requires sizeof(T) > 1; });
template <class T> requires D2<T> && true void w1();
template <class T> requires (sizeof(T) > 2) void w2();
template <class T> requires (static_cast<bool>(1)) void w3();
template <class T> constexpr bool good = sizeof(T) > 1;
template <class T> concept D5 = good<T>;
template <class T> constexpr bool asks() { return true; }
template <class T> concept D6 = asks<T>();
template <class T> concept D7 = []{ return true; }();
template <class T, class... U> concept D8 = (D2<U> && ...) && ((sizeof(U) == 1) || ...);
