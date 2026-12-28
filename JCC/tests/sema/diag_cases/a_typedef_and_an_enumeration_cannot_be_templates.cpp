template <class T> typedef T X; // error
template <class T> enum t0 { a0 }; // error
template <class T> enum class t1 : int; // error
template <class T> struct A {
    enum E : int;
    enum F { f };
};
template <class T> enum A<T>::E : int { e };
enum C { c };
template <class T> enum C returns() { return c; }
template <class T> void takes(enum C) {}
