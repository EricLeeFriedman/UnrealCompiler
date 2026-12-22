template <class T> struct A {};
template <> struct A<int> {};
template <> struct A<int> {};  // error
template <> struct A<long> {};
template <class T, int N> struct B {};
template <> struct B<int, 3> {};
template <> struct B<int, 4> {};
template <> struct B<int, 3> {};  // error
typedef int Int;
template <> struct A<Int> {};  // error
template <> struct A<char>;
template <> struct A<char> {};
template <class T> struct A<T*> {};
