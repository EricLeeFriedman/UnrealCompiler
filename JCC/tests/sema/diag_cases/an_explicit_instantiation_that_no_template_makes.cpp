template<class T> void take(const T&) {}
template void take<int>(int&);  // error
template void take<int>(const int&);
template void take<char>(const char&);
struct S {
    template<class T> bool smooth(const T* p, int n);
    template<class T, int D> static int many(T (&a)[D]);
    void plain(int) {}
};
template<class T> bool S::smooth(const T* p, int n) { return p && n; }
template<class T, int D> int S::many(T (&a)[D]) { return D + (a != nullptr); }
template bool S::smooth<double>(double*, int);  // error
template bool S::smooth<double>(const double*, int);
template bool S::smooth(const float*, int);
template int S::many<int, 3>(int (&)[3]);
namespace N {
template<class T> T twice(T v) { return v + v; }
template<class... A> void all(A...) {}
template<class T> auto kind(T v) -> decltype(v + 1) { return v + 1; }
}
template int N::twice<int>(int);
template void N::all<int, char>(int, char);
template int N::kind<int>(int);
template<class T> void decay(T) {}
template void decay<const int>(int);
template void decay<int*>(int* const);
template<class T> void array_of(T a[4]) { (void)a; }
template void array_of<int>(int*);
template<class T> struct V { void f(const T*) {} template<class U> void g(U) {} };
template void V<int>::f(const int*);
template void V<int>::g<char>(char);
