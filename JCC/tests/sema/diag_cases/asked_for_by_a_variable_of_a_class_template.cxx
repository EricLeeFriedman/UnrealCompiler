// flags: --messages
// An error in a class or variable template's own text names what asked for the instance.
struct S {};
template <class T> struct Big { static_assert(sizeof(T) > 4, "small"); }; // error
template <class T> struct Holds { Big<T> b; };
template <class T> struct Typed { typename T::type x; }; // error
template <class T> constexpr int v = T::n; // error
Holds<char> h; // asked
Typed<S> t; // asked
int x = v<S>; // asked
