// A call that two function templates take alike, though one of them has a constraint, and one that no template takes.
template <class T> concept Small = sizeof(T) <= 4;
template <class T> struct Box {};
template <class... T> struct Tup {};
template <class R, class... A> using Fn = R (*)(A...);
template <class T> int by_value(T);
template <Small T> int by_value(T&&);
template <class T> int with_pack(T&, int = 0);
template <class T, class... X> int with_pack(T, X&...);
template <Small T> int alike(T);
template <class T> int alike(T);
template <class T> int three(T);
template <class T> int three(T&&);
template <class T> int three(const T&, ...);
template <class... X> int boxes(Tup<Box<X>...>);
template <class T, class... X> int pointer(Fn<T, X...>);
template <class T> int nested(const T* const*);
template <class T> int nested2(const T**);
template <class T> int crossed(Tup<T, T>);
int function(int, char);
void uses(int i, int** p, Tup<int> t, Tup<Box<int>, Box<char>> b, Tup<int, char> c) {
    by_value(1);      // error
    with_pack(i);     // error
    alike(1);
    three(1);         // error
    boxes(b);
    boxes(t);         // error
    pointer(function);
    pointer(&function);
    nested(p);
    nested2(p);       // error
    crossed(c);       // error
}
