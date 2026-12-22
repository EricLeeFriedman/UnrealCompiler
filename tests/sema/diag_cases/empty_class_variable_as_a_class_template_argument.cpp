// A non-const variable of a class that holds nothing is a constant for a class-type template
// parameter: copying it reads no memory.
template <class T, class U> struct same;
template <class T> struct same<T, T> {};

struct E {};

template <E e> struct W {};

template <E e> void f(W<e>) {
    same<E, decltype(e)> s = {};
    same<const E&, decltype((e))> s2 = {};
}

E g;
W<g> w;

void use() { f<g>(w); }
