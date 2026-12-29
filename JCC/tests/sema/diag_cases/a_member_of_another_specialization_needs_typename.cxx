template <class T> struct V { typedef int iterator; static int value; template <class U> struct W {}; };
template <class T> void f(int p) {
    V<T>::iterator it; // error
    typename V<T>::iterator ok;
    V<int>::iterator fine;
    for (V<T>::iterator i = 0; i;) {}
    V<T>::value * p;
    V<T>::value = p;
}
template <class T> struct S {
    typedef int U;
    void g() { S<T>::U x; }
    void h();
};
template <class T> void S<T>::h() { S<T>::U x; }
template <class T> struct P;
template <class T> struct P<T*> { typedef int U; void g() { P<T*>::U x; } };
namespace n { template <class T> struct V { typedef int iterator; }; }
template <class T> void g() { n::V<T>::iterator a; ::V<T>::iterator b; }
