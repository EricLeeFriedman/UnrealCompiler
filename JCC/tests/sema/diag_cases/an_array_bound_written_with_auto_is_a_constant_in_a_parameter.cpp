// C++23's "auto(x)" is a constant where x is, in the bound of a function template's array parameter.
template <class T> void f(T[auto(10)]);
template <class T> void g(T (&)[sizeof(auto{10})]);
void h() {
    int a[10];
    char b[4];
    f(&a[0]);
    g(b);
}
