struct never;
extern "C" struct never declared_elsewhere;
extern "C" { extern struct never declared_too; }
struct never made_here;  // error

// A comparison rewritten to "(a <=> b) @ 0" gives what that operator returns.
template <typename L> struct Op { L l; int n; };
struct A {};
struct B {};
constexpr Op<A> operator<=>(A a, B) { return {a, 1}; }
template <typename T, typename V> constexpr int operator<(Op<T> a, V) { return a.n; }
void rewritten(A a, B b) { int k = a < b; (void)k; }

// The built-in comparison of an enumeration is better than a function template that takes the two as they are.
namespace named {
enum class E { a, b };
template <class T> constexpr bool operator==(const T&, const T&) { return false; }
template <class T> constexpr bool operator<(T, T) { return true; }
}
static_assert(named::E::a == named::E::a);
static_assert(!(named::E::a != named::E::a));
static_assert(!(named::E::a < named::E::a));
static_assert(named::E::a == named::E::b);  // error

enum U { u };
struct R {};
template <typename T> R operator<=(U, T);
extern bool declared;
extern decltype(u <= u) declared;
