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
template <class T> struct P {};
template <class T> struct P<T*> { void f() {} };
template void P<int*>::f();
template <class T> struct Q { void f() {} };
template <class T> struct Q<T*> {};
template void Q<int*>::f(); // error
namespace N { template <class T> struct M { void g() {} }; }
template void N::M<N::M<int>>::g();
