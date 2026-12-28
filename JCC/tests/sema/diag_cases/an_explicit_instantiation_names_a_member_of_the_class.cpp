struct Base { void in_base() {} };
template <class T> struct a : Base {
    a() {}
    void f() {}
    template <class U> void g() {}
    static int s;
};
template <class T> int a<T>::s;
template void a<int>::f();
template void a<int>::g<int>();
template a<int>::a();
template void a<char>::nope(); // error
