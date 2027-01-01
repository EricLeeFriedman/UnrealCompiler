// Where validity is asked: a list given to operator= makes its parameter or not, narrowing for one, and no constructor template takes an
// abstract class by value.
struct S0 { int v; };
struct C1 { C1& operator=(S0); C1(int, int); };  // plain-data-ok: what is tested
struct C0 { C0(const C0&) = delete; template <class V> explicit C0(V); };  // plain-data-ok: what is tested
struct C4 { virtual int v() = 0; template <class V> C4(V); };  // plain-data-ok: what is tested
template <class T> T&& val() noexcept;
#define Q(N, E) template <class T, class U> concept N = requires { E; };
Q(asg, val<T>() = {val<U>()}) Q(cast, static_cast<T>(val<U>())) Q(par, T(val<U>())) Q(lst, T{val<U>()})
static_assert(!asg<C1, long long&&>);
static_assert(asg<C1, int&&>);
static_assert(asg<C1, short>);
static_assert(!asg<C1, double>);
static_assert(!cast<C0, const C4&>);
static_assert(!par<C0, const C4&>);
static_assert(!lst<C0, C4&>);
static_assert(cast<C0, int>);
static_assert(1 == 2);  // error
