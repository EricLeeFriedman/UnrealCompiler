template <int N> template <int M> struct H {}; // error
template <class T> template <class U> void f() {} // error
struct S {
    template <class T> template <class U> void g(); // error
};
template <class T>
struct A {
    template <class U>
    struct B {
        void g();
    };
};
template <class T>
template <class U>
void A<T>::B<U>::g() {}
// (Of a "template <>" too many clang only warns.)
template <> template <class T> void warned(T);
template <class T> template <> void refused(T); // error
