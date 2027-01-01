// flags: --messages
// A constraint that is not met: the note says which part of it is false, down to the atom.
template <class T> concept HasValue = requires { typename T::value_type; };
template <class T> concept Big = sizeof(T) > 4 && HasValue<T>;
struct Has { using value_type = int; double pad; };
template <HasValue T> void f(T);  // considered
template <class T> requires (sizeof(T) > 4) void g(T);  // considered
template <Big T> void h(T);  // considered
template <class T> requires requires (T t) { t.size(); } void k(T);  // considered
template <HasValue T> struct X {};
void t() {
    f(1);  // error
    g('a');  // error
    h(1);  // error
    k(2);  // error
    X<int> x;  // error
    f(Has{});
    g(1.0);
    h(Has{});
    X<Has> y;
}
