struct A { typedef int t; };
template <class T> struct S { typename t a; }; // error
template <class T> struct Taken { using own = T; typename own a; typename T b; typename A c; void f(typename T x) { typename T y = x; (void)y; } };
Taken<int> taken;
