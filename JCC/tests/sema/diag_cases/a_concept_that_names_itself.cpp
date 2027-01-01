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
