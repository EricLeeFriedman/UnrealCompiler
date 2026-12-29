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
