// A specialization written without "template<>".
template<class T> struct S { static const int i; void g(); };
const int S<bool>::i = 5;  // error
void S<int>::g() {}  // error
template<class T> void f(T) {}
void f<int>(int) {}  // error
template<> void f<long>(long) {}
template void f<char>(char);
struct Q { template<class T> friend void q(T); };
template<class T> void q(T) {}
struct R { friend void q<int>(int); };
