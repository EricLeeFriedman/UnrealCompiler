// "value(T::value)" after the name of a static data member makes the member, "f(typename T::type)" declares a function
struct X { X(int v); X(int a, int b); };
template <int N> struct K { static X value; };
template <int N> X K<N>::value(N);
template <typename T> struct C { static X value; static X two; static X times; static X size; static void f(typename T::type); };
template <typename T> X C<T>::value(T::value);
template <typename T> X C<T>::two(T::a, T::b);
template <typename T> X C<T>::times((T::value * 2));
template <typename T> X C<T>::size(sizeof(T));
template <typename T> void C<T>::f(typename T::type);  // error
struct S { static void f(int); };
void S::f(int);  // error
struct M { template <typename T> static X value; };
template <typename T> X M::value(T::a, T::b);
template <typename T> struct D { static int type_only; static X made; };
template <typename T> int D<T>::type_only(decltype(D::type_only));  // error
template <typename T> X D<T>::made(typename T::type(3));
