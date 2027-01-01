template <class T> concept C = C<T*>; // error
static_assert(C<int>);
namespace N {
template <class T> concept C = sizeof(T) == 4;
}
template <class T> concept D = N::C<T>;
static_assert(D<int>);
struct S { template <class U> static constexpr bool E = true; };
template <class T> concept E = S::E<T>;
static_assert(E<int>);
// (Another one of that name.)
namespace M { template <class T> concept C = C<T> && sizeof(T) == 4; }
static_assert(!M::C<char> || C<char>);
struct Holds { template <class U> struct F {}; };
template <class T> concept F = requires { typename T::template F<int>; };
static_assert(F<Holds>);
template <class T> concept G = requires(int G) { G<3; };
static_assert(G<int>);
