// Two partial specializations that match and that neither their arguments nor their constraints order, [temp.spec.partial.match].
template <int> struct IntOf {};
template <unsigned long long> struct SizeOf {};
template <auto> struct AnyOf {};
template <int...> struct IntsOf {};
template <class...> struct ListOf {};

// The number is an int wherever it stands, so "auto" is no more general than "int" there.
template <class> struct A { static constexpr int v = 0; };
template <int N> struct A<IntOf<N>> { static constexpr int v = 1; };
template <auto N> struct A<IntOf<N>> { static constexpr int v = 2; };
template <int N> struct A<AnyOf<N>> { static constexpr int v = 3; };
template <auto N> struct A<AnyOf<N>> { static constexpr int v = 4; };
template <int N, int... Ns> struct A<IntsOf<N, Ns...>> { static constexpr int v = 5; };
template <auto N, int... Ns> struct A<IntsOf<N, Ns...>> { static constexpr int v = 6; };
const int a1 = A<IntOf<1>>::v;  // error
const int a2 = A<AnyOf<1>>::v;
const int a3 = A<IntsOf<1, 2>>::v;  // error

// Two types of which neither is the place's.
template <class> struct B { static constexpr int v = 0; };
template <long N> struct B<IntOf<N>> { static constexpr int v = 1; };
template <char N> struct B<IntOf<N>> { static constexpr int v = 2; };
template <int N> struct B<SizeOf<N>> { static constexpr int v = 3; };
template <unsigned long long N> struct B<SizeOf<N>> { static constexpr int v = 4; };
const int b1 = B<IntOf<1>>::v;  // error
const int b2 = B<SizeOf<1>>::v;

// The bound of an array.
template <class> struct C { static constexpr int v = 0; };
template <class T, int N> struct C<T[N]> { static constexpr int v = 1; };
template <class T, unsigned long long N> struct C<T[N]> { static constexpr int v = 2; };
const int c1 = C<int[3]>::v;  // error

// Constraints of which neither implies the other.
template <class T> concept Small = sizeof(T) <= 4;
template <class> struct D { static constexpr int v = 0; };
template <Small T> struct D<T> { static constexpr int v = 1; };
template <class T> requires(sizeof(T) > 1) struct D<T> { static constexpr int v = 2; };
const int d1 = D<char>::v;
const int d2 = D<int>::v;  // error
const int d3 = D<double>::v;

// The same specialization, declared and then defined.
template <class> struct E;
template <long N> struct E<IntOf<N>>;
template <long N> struct E<IntOf<N>> { static constexpr int v = 1; };
template <Small T> struct E<ListOf<T>>;
template <Small T> struct E<ListOf<T>> { static constexpr int v = 2; };
template <class T, long N> struct E<T[N]>;
template <class T, long N> struct E<T[N]> { static constexpr int v = 3; };
const int e1 = E<IntOf<1>>::v + E<ListOf<int>>::v + E<int[2]>::v;

// Declared and then defined under a requires-clause, by another name too.
template <class> struct F;
template <class T> requires requires(T t) { t.a; } struct F<T>;
template <class T> requires requires(T t) { t.b; } struct F<T>;
template <class T> requires requires(T t) { t.a; } struct F<T> { static constexpr int v = 1; };
template <class T> requires requires(T t) { t.b; } struct F<T> { static constexpr int v = 2; };
template <class T> requires(sizeof(T) > 1) struct F<T*>;
template <class U> requires(sizeof(U) > 1) struct F<U*> { static constexpr int v = 3; };
struct HasA { int a; };
struct HasB { int b; };
struct HasBoth { int a, b; };
const int f1 = F<HasA>::v + F<HasB>::v + F<int*>::v;
const int f2 = F<HasBoth>::v;  // error
