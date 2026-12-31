// A member function with no type in a class template, and a class or enumeration defined inside a type-id.
namespace bad1 { template <typename> class Bar { foo() { } }; }  // error
namespace bad2 { template <typename> class Bar { foo(); }; }  // error
namespace bad3 { int x = sizeof(struct S { int a; }); }  // error
namespace bad4 { void f(void* p) { (void)(struct S { int a; }*)p; } }  // error
namespace bad5 { void f(void* p) { auto q = static_cast<struct S { int a; }*>(p); } }  // error
namespace bad6 { template <class T> struct B {}; B<enum E { e }> b; }  // error

namespace valid {
template <class T> struct S { S<T>() {} ~S<T>() {} operator T() { return T(); } template <class U> S(U); };
template <class T> template <class U> S<T>::S(U) {}
template <class T> struct Out { template <class U> struct In { In(); ~In(); }; };
template <class T> template <class U> Out<T>::In<U>::In() {}
using A = struct { int x; };
typedef struct { int y; } B;
int a = sizeof([] { struct S { int x; }; return S{}; });
template <auto V> struct W {}; W<[] { struct S {}; return 1; }> w;
void f() { struct { int a; } arr[] = {{1}}; for (struct S { int i; } s = {0}; s.i < 1; ++s.i) {} }
}
