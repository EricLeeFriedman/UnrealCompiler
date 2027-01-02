// Each of these is valid; --check once refused them.
namespace inherited_into_a_constant {
struct R { const void* p = 0; };
struct B { int v; constexpr B(R* r, int v) : v(v) { r->p = this; } };
struct D : B { using B::B; int w = v + 1; };
struct E { R r; int k = 2; D d{&r, 5}; };
constexpr E e;
}
namespace cast_past_a_deleted_constructor {
struct E { int a; };
struct C { int z; template <class U> C(U) = delete; C(const C&) = default; };
using R = C&&;
int run() { E e{5}; R called = R(e); return called.z; }
}
namespace predefined_name_as_an_argument {
template <class T> struct holder;
template <unsigned long long N> struct holder<const char[N]> { static const int size = N; };
int by_value() { return holder<decltype(__func__)>::size; }
}
namespace zero_constant_for_a_pointer_in_a_template {
struct Text { int seen; Text& operator+=(const char* p) { return *this; } };
template <class T> int in_template(T) { Text s = {5}; const int z = 0; s += z; return s.seen; }
int outside() { return in_template(1); }
}
namespace friend_of_a_class_declared_further_down {
struct Whole {
    int f() { return Part{3} + 1 + twice(Part{3}); }
    struct Part { int v; friend int operator+(Part p, int n) { return p.v + n; } friend int twice(Part p) { return p.v * 2; } };
};
int run() { Whole w; return w.f(); }
}
