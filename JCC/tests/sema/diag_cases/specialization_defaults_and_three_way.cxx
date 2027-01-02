template<class T> void f(T);
template<> void f<int>(int i = 2) {}  // error
template<class T> struct X { template<class U> void m(T, U); };
template<> template<> void X<int>::m(int, int = 17) {}  // error
template<class T> void g(T, int);
template<> void g(int, int = 1);  // error
struct C { template<class T> void h(T); template<> void h<int>(int = 1) {} };  // error
template<class T> void k(T, int = 3);
template<> void k<int>(int, int) {}
template<> struct X<long> { void m(long, int = 3); };
void order(int* p, int* q, int i) {
    (void)(i <=> i);  // error
    (void)(i <=> p);  // error
    (void)(p <=> 1);  // error
}
