typedef decltype(sizeof(0)) size_t;
struct I { enum t {}; };
typedef int E;
void f() { enum E a; } // error
namespace N { enum F {}; }
using N::F;
void g() { enum F b{}; }
template<class A> struct S { template<typedef int x, int> struct A4; }; // error
template<class T> void operator delete(void* raw) {} // error
struct P { template<class T> static void* operator new(T) { return 0; } }; // error
struct Q { template<class... A> static void* operator new(size_t, A...); };
template<class T> void operator delete(void*, T*) {}
