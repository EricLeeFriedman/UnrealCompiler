// What __is_constructible and the other traits of two types say, where it takes more than the types' kinds to tell.

template <class A, class B> constexpr bool made = __is_constructible(A, B);
template <class A, class B> constexpr bool quiet = __is_nothrow_constructible(A, B);
template <class A, class B> constexpr bool plain = __is_trivially_constructible(A, B);
template <class A, class B> constexpr bool given = __is_assignable(A, B);
template <class A, class B> constexpr bool given_quietly = __is_nothrow_assignable(A, B);
template <class A, class B> constexpr bool given_plainly = __is_trivially_assignable(A, B);

struct B { int m; int f(); };
struct D : B {};
struct V : virtual B {};
enum E { e0 };
struct Imp { Imp(int) noexcept; operator int() const noexcept; };
struct Refers { operator int&(); operator const B&() const; };
struct FromNull { FromNull(decltype(nullptr)); operator decltype(nullptr)() const; };
struct ToAny { template <class T> operator T() const; };
struct Moves { Moves(const Moves&); Moves(Moves&&) noexcept; Moves& operator=(const Moves&); Moves& operator=(Moves&&) noexcept; };

namespace scalars {
static_assert(made<int*, FromNull> && made<int B::*, FromNull> && made<int (*)(int), FromNull>);
static_assert(made<int B::*, ToAny> && __is_convertible(ToAny, int (B::*)()));
static_assert(!made<E, int B::*> && !made<E, int(int)> && !made<E, Imp> && !made<int*, Imp> && !made<void*, int B::*>);
static_assert(quiet<int, Imp> && !quiet<int, Refers> && !quiet<E, Imp> && !plain<int, Imp>);
static_assert(!plain<int&, Refers> && !plain<const int&, Imp> && made<int&, Refers>);
static_assert(!plain<const Imp&, int> && plain<const B&, D> && !plain<const B&, Refers>);
static_assert(given_quietly<int&, Imp> && !given_quietly<int&, Refers> && !given_plainly<int&, Imp>);
}  // namespace scalars

namespace arrays {
static_assert(made<int[3], int> && made<int[3], double> && !made<int[3], int*> && !made<int[3], int[3]>);
static_assert(__is_constructible(int[2], int, int) && !__is_constructible(int[2], int, int, int));
static_assert(made<Imp[1], int> && !made<Imp[2], int> && quiet<Imp[1], int> && !plain<Imp[1], int>);
}  // namespace arrays

namespace classes {
static_assert(!quiet<Imp, Refers> && quiet<B, D> && plain<B, D> && quiet<B, V> && plain<B, D&>);
static_assert(quiet<D, B> && quiet<B, Imp> && !plain<B, Imp> && !made<D, int> && !plain<D, int>);
static_assert(given_quietly<Imp&, int> && given_quietly<Imp&, E> && !given_quietly<Imp&, Refers> && !given_plainly<Imp&, int>);
static_assert(given_quietly<B&, D> && given_plainly<B&, D&> && given_quietly<B&, V> && given_quietly<V&, V>);
union U { int a; float b; };
static_assert(made<U, int> && plain<U, int> && quiet<U, Imp> && !made<U, B>);
struct Unnamed { union { int a; float f; }; int z; };
static_assert(!made<Unnamed, B> && made<Unnamed, Unnamed>);
struct Flexible { int n; int rest[]; };
static_assert(quiet<Flexible, int> && plain<Flexible, int>);
struct Hidden { protected: Hidden(); ~Hidden(); };
struct Shown : Hidden {};
static_assert(quiet<Shown, Hidden>);
}  // namespace classes

namespace inherited_constructors {
struct Two { Two(int, int = 0) noexcept; };
struct Inherits : Two { using Two::Two; };
struct Deletes : Two { using Two::Two; Moves held; };
static_assert(made<Inherits, int> && quiet<Inherits, int> && __is_convertible(int, Inherits));
static_assert(!made<Deletes, int> && !__is_convertible(int, Deletes) && !given<Deletes&, int>);
struct TwoWays { operator int(); operator long(); };
static_assert(made<Two, TwoWays> && !quiet<Two, TwoWays>);
}  // namespace inherited_constructors

namespace taken_by_value {
union Fixed { Moves held; int i; };
struct Takes { template <class T> requires(sizeof(T) >= 4) Takes(T) noexcept; template <class T> requires(sizeof(T) >= 4) Takes& operator=(T) noexcept; };
static_assert(made<Takes, int> && made<Takes, B> && !made<Takes, Fixed> && !made<Takes, const volatile B>);
static_assert(!__is_convertible(Fixed, Takes) && !given<Takes&, Fixed> && !given<Takes, Fixed>);
}  // namespace taken_by_value

namespace converted_without_throwing {
static_assert(__is_nothrow_convertible(int, Imp) && __is_nothrow_convertible(Imp, int) && !__is_nothrow_convertible(Refers, int&));
static_assert(__is_nothrow_convertible(void, void) && !__is_nothrow_convertible(int, void) && !__is_nothrow_convertible(int, int*));
static_assert(__is_nothrow_convertible(int, Refers));  // error
}  // namespace converted_without_throwing

namespace temporaries {
static_assert(!__reference_binds_to_temporary(const int&, int) && __reference_constructs_from_temporary(const int&, int));
static_assert(__reference_binds_to_temporary(const long&, int) && !__reference_binds_to_temporary(const B&, D));
static_assert(!__reference_constructs_from_temporary(const int (&)[], int (&)[3]));
}  // namespace temporaries

namespace closures {
auto nothing = [](int a) { return a; };
using L = decltype(nothing);
static_assert(__is_trivial(L) && __is_pod(L) && __is_standard_layout(L) && __has_trivial_copy(L) && __has_nothrow_copy(L));
static_assert(__has_trivial_assign(L) && !__has_trivial_assign(const L) && __has_trivial_constructor(L) && __has_nothrow_constructor(L));
static_assert(!__is_empty(B[2]) && !__is_empty(D[2]) && !__is_empty(L[2]));
}  // namespace closures

// An object made for a parameter of its class is that parameter: noexcept asks for no copy of it, as the trait does.
struct Throws {
    Throws(Throws&&) noexcept(false);
    Throws(int) noexcept;
};
struct Kept {
    Kept(const Kept&) = delete;
};
Throws throws() noexcept;
Kept kept() noexcept;
struct Taker {
    Taker(Throws) noexcept;
    Taker(Kept) noexcept;
};
struct TwoTaken {
    TwoTaken(const Throws&, Taker) noexcept;
};
static_assert(noexcept(Taker(throws())) && noexcept(Taker{kept()}) && noexcept(TwoTaken(throws(), throws())));
static_assert(!noexcept(Taker(static_cast<Throws&&>(throws()))) && !__is_nothrow_constructible(Taker, Throws) && !__is_constructible(Taker, Kept));
