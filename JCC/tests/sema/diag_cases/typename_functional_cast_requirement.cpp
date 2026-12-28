// "typename T::type();" in a requires expression is an expression requirement, not a type one.
template <class T>
requires requires {
    typename T::type;
    typename T::type();
    (typename T::type());
}
void f(T) {}
