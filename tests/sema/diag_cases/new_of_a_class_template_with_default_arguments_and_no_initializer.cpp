// "new A" with no initializer, A a class template whose arguments all have defaults: the class
// is deduced as "A()" would.
template <class T = void> struct A {};

template <class X, class Y> struct same;
template <class X> struct same<X, X> {};

void use() {
    A<void>* p = new A;
    auto* q = new A;
    same<decltype(new A), A<void>*> s = {};
    (void)p;
    (void)q;
    (void)s;
}
