// "throw a" of a parameter that is an rvalue reference, or the object itself, moves from it: valid of a class with no copy.
struct Moved { Moved(Moved&&) = default; };  // plain-data-ok: what is tested
template <class T> constexpr bool thrown_rvalue = requires(T&& a) { throw a; };
template <class T> constexpr bool thrown_object = requires(T a) { throw a; };
template <class T> constexpr bool thrown_lvalue = requires(T& a) { throw a; };
static_assert(thrown_rvalue<Moved>);
static_assert(thrown_object<Moved>);
static_assert(!thrown_lvalue<Moved>);
static_assert(!thrown_rvalue<volatile Moved>);
static_assert(thrown_lvalue<Moved>); // error
