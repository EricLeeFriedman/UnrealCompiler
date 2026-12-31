// "Ts...[N]" where else a type stands.
struct A { int a; using type = long long; };
struct B { char b; using type = short; };
template<class... T> struct S : T...[0] { T...[1] second; const T...[1] c{}; typename T...[0]::type t; static T...[1] st; };
template<int N, class... T> T...[N] pick(T... t);
template<class... T> auto last(T...) -> T...[sizeof...(T) - 1];
static_assert(__is_base_of(A, S<A, int>));
static_assert(__is_same(decltype(S<A, int>::second), int));
static_assert(__is_same(decltype(S<A, int>::t), long long));
static_assert(__is_same(decltype(pick<1>('a', 2)), int));
static_assert(__is_same(decltype(last(1, 'b', 2.0)), double));
template<class... T> void params(T...[0] a, const T...[1]& b) { for (T...[0] i = 0; i < 3; ++i) {} try {} catch (T...[0]) {} }
template void params<int, char>(int, const char&);
static_assert(__is_same(decltype(S<A, int>::second), char)); // error
