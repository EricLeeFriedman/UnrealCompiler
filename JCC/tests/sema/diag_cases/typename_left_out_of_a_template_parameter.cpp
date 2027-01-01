// clang-cl (and cl.exe) take a dependent type without "typename" here.
template <class T> struct A { using type = T; };
template <class T, A<T>::type V = 0> void f() {}
template <class T, A<T>::type = 0, class U = int> void g() {}
template <class T, A<T>::type V> struct S {};
S<int, 1> s;
void h() {
    f<int>();
    f<int, 3>();
    g<int>();
}
template <B<int>::type V> struct R {}; // error
