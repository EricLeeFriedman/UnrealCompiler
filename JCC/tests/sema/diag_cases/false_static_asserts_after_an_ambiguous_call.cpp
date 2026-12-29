// A call that is ambiguous in a "requires" leaves the static_asserts after it judged. One that a function declared later makes so
// does not count for a concept that was asked before.
template <int V> struct Int { };
template <template <auto> class C, auto A> constexpr int f(C<A>) { return 1; }
template <template <int...> class C, int... A> constexpr int f(const C<A...>&, int = 0) { return 2; }
template <class T> constexpr int taken(T t) { if constexpr (requires { f(t); }) return 1; else return -1; }
static_assert(taken(Int<7>()) == -1);
static_assert(taken(Int<7>()) == 1);  // error
static_assert(sizeof(int) == 5);  // error

namespace later {
struct A { };
int g(A);
template <class T> concept Given = requires(T t) { g(t); };
static_assert(Given<A>);
int g(const A&);
static_assert(Given<A>);
}
