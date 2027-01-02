// What the members of a class template need a constant for, made with a class whose member is a variable.
struct Variable { static int n; static int f(); static bool b; };
struct Constant { static const int n = 3; static constexpr int f() { return 2; } static constexpr bool b = true; };
template <int N> struct Number {};
template <class T> struct Value { static const int v = T::n; }; // error
Value<Constant> v1;
Value<Variable> v2;
template <class T> struct Call { static const int v = T::f(); }; // error
Call<Constant> c1;
Call<Variable> c2;
template <class T> struct Names { enum { v = T::n }; }; // error
Names<Constant> e1;
Names<Variable> e2;
template <class T> struct Bits { int a : T::n; }; // error
Bits<Constant> b1;
Bits<Variable> b2;
template <class T> struct Union { union { int a; int b : T::n; }; }; // error
Union<Constant> u1;
Union<Variable> u2;
template <class T> struct Member { Number<T::n> m; }; // error
Member<Constant> m1;
Member<Variable> m2;
template <class T> struct Base : Number<T::n> {}; // error
Base<Constant> d1;
Base<Variable> d2;
template <class T> struct Takes { void f(Number<T::n>); }; // error
Takes<Constant> t1;
Takes<Variable> t2;
template <class T> struct Asserts { static_assert(T::n); int a; }; // error
Asserts<Constant> s1;
Asserts<Variable> s2;
template <int N> struct Divides {
    static const int v = 10 / N; // error
    static const int w = N == 0 ? 0 : 10 / N;
    enum { x = N && 10 / N };
};
Divides<5> q1;
Divides<0> q2;
// What waits for a use: a constexpr or an inline member, a default argument, a scoped enumeration.
template <class T> struct Waits {
    static constexpr int v = T::n;
    static inline const int w = T::n;
    void f(int x = sizeof(Number<T::n>));
    enum class E { v = T::n };
};
Waits<Variable> w;
// The same of a class that is no template.
extern const int outside;
int variable;
int function();
struct Plain {
    static const int a = variable; // error
    static const int b = function(); // error
    static const int c = 1 / 0; // error
    static const int d = outside; // error
    static const int e = sizeof(variable) + Constant::f();
    static const bool f = noexcept(variable);
    static const int g;
};
const int Plain::g = function();
struct Derived : Number<variable> {}; // error
struct Fine : Number<Plain::e> {};
