// flags: -Wbitwise-instead-of-logical -Wmicrosoft-unqualified-friend -Wdllexport-explicit-instantiation-decl
// "|" of two truth values where "||" was likely meant, a friend named from outside the namespace, and an exported
// declaration of an instantiation.
bool f();
constexpr bool cf() { return true; }
struct S { bool m(); bool b; int i; bool operator!() const; };
void take(bool, int);
void uses(bool a, bool b, int i, S s, bool* p, volatile bool v) {
    bool r = f() | f();                       // error
    r = a | f();
    r = a & s.m();
    r = (i == 1) | (s.m());
    r = !a & f();
    r = (a && b) | cf();
    r = f() | a;
    r = a | b;
    r = a | s.b;
    r = a | p[0];
    r = i | f();
    r = a | (b = true);
    r = a | (i++ > 0);
    int n = s.i | f();
    r = a | bool(i);
    r |= f();
    r = a ^ f();
    r = f() || f();
    take(a | f(), 0);
    if (a & (f() || b)) {}
}
struct Outer {};
template <class T> struct OuterT;
namespace N {
struct Near {};
struct C {
    friend struct Outer;                      // error
    friend class OuterT<int>;
    friend struct Near;
    friend struct Fresh;
    friend struct ::Outer;
    template <class T> friend struct OuterT;
};
namespace M { struct D { friend struct Near; }; }   // error
}
template <class T> struct A { void m() {} };
extern template struct __declspec(dllexport) A<int>;        // error
extern template class __attribute__((dllexport)) A<float>;  // error
extern template struct __declspec(dllimport) A<char>;
template struct __declspec(dllexport) A<short>;
extern template __declspec(dllexport) void A<long>::m();
class Base {};
namespace P {
struct Heir : Base { friend class Base; };   // (the base's own name, found in the class)
struct Other { friend class Base; };         // error
}
