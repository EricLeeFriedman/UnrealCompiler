// Names that may be found only at instantiation are not errors. One that depends on nothing is.
template <class T> struct Base { int member; };
template <class T> struct Derived : Base<T> {
    void f() { if (member) {} member; }   // a member of a dependent base
};
template <class T> void adl(T t) { if (later(t)) {} later(t); }   // found by argument-dependent lookup
template <class T> void discarded() {
    if constexpr (sizeof(T) == 0) { if (nowhere1) {} nowhere2; }  // error (looked up where it is written)
}
template <class T> auto unevaluated(T t) -> decltype(nowhere3) { return sizeof(nowhere4); }  // error
void g() {
    if constexpr (false) { }
    decltype(0) x = sizeof(sizeof(int));
    (void)x;
}
void h() {
    (void)sizeof(nowhere5);   // error
}
