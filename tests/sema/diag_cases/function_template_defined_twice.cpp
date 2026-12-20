// A function template defined twice with the same signature is an error; one declared first, an overload, or a specialization is not.
template <typename T> void declared_then_defined(T);
template <typename U> void declared_then_defined(U) {}

template <typename T> void overloaded(T) {}
template <typename T> void overloaded(T, int) {}
template <typename T> void overloaded(T*) {}
template <int N> void overloaded() {}
template <> void overloaded<int>(int) {}

template <class T, class U> void order(T, U) {}
template <class T, class U> void order(U, T) {}

void valid() {
    declared_then_defined(1);
    overloaded(1);
    overloaded(1, 2);
    overloaded<3>();
}

template <typename T> void again(T) {}
template <class U> void again(U) {}    // error

template <int I> void value() {}
template <int> void value() {}         // error
