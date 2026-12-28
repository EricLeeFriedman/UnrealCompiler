// flags: --ir --check-sources
// "using ::operator==;" in a namespace: an operator found by its name there and again among the arguments' namespaces is one function, which
// ties with none, so what compares by it is no deleted "= default" and holds in a "requires".
struct Guid { unsigned a; friend bool operator==(const Guid& x, const Guid& y) { return x.a == y.a; } };
struct Other { int b; };
bool operator==(const Other& x, const Other& y) { return x.b == y.b; }
namespace N {
using ::operator==;
struct X { Guid g; Other o; friend bool operator==(const X&, const X&) = default; };
struct Y { Guid g; bool operator==(const Y&) const = default; };
template <class T> constexpr bool same = requires(const T& t) { t == t; };
static_assert(same<Guid> && same<Other> && same<X> && same<Y>);
}
int run(N::X& a, N::X& b, N::Y& c) { return (a == b) + (a != b) + (c == c); }
struct Number { int n; friend bool operator<(const Number& a, const Number& b) { return a.n < b.n; } };
bool operator<(const Other& a, const Other& b);
template <class T> struct Many { T t; };
template <class T> bool operator==(const Many<T>& a, const Many<T>& b) { return a.t == b.t; }
struct Rewritten { int n; friend bool operator==(const Rewritten& a, int b) { return a.n == b; } };
namespace N {
using ::operator<;
using ::operator==;
struct Z { Many<int> m; Many<Guid> g; friend bool operator==(const Z&, const Z&) = default; };
static_assert(same<Z> && same<Many<int>>);
template <class T, class U> constexpr bool equal = requires(const T& t, const U& u) { t == u; };
template <class T> constexpr bool less = requires(const T& t) { t < t; };
static_assert(less<Number> && !less<Guid> && equal<Rewritten, int> && equal<int, Rewritten> && !equal<Rewritten, Rewritten>);
// Still none that is best.
struct A { int a; A(int); };
struct B { int b; B(int); };
bool operator==(A, B);
bool operator==(B, A);
}
namespace M {
using N::operator==;
template <class T> constexpr bool same = requires(const T& t) { t == t; };
struct Both { operator N::A() const; operator N::B() const; };
static_assert(!same<Both>);
}
int more(N::Z& a, N::Z& b) { return a != b; }
