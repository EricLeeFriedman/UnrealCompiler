// A member defined outside its class or namespace that nothing there declares.
struct A {
    A();
    int f(int);
    int g(int[], const int);
    int h() const;
    void overloaded(int) &;
    void overloaded(int) &&;
    template <class T> int t(T);
    static int s;
    struct In { int f(); };
    operator int();
};
namespace N {
int f(int);
extern int e;
inline namespace V { int in_inline(); }
struct Friend { friend int befriended(Friend); };
}
template <class T> struct Z { int f(); static int s; template <class U> int t(U); Z(); };
template <class T> struct Z<T*> { int p(); };
template <> struct Z<int> { int i(); };

A::A(char) {}  // error
A::~A() {}  // error
int A::nothing() { return 1; }  // error
int A::nothing_too = 1;  // error
int A::f() { return 1; }  // error
int A::f(int) const { return 1; }  // error
long A::f(int) { return 1; }  // error
int A::h() { return 1; }  // error
void A::overloaded(char) & {}  // error
int A::In::g() { return 1; }  // error
int N::nothing() { return 1; }  // error
int N::nothing_too = 1;  // error
int N::f(char) { return 1; }  // error
template <class T> int Z<T>::nothing() { return 1; }  // error
template <class T> template <class U> int Z<T>::nothing_too(U) { return 1; }  // error
int Z<int>::nothing() { return 1; }  // error

A::A() {}
int A::f(int) { return 1; }
int A::g(int* a, int b) { return a[b]; }
int A::h() const { return 1; }
void A::overloaded(int) & {}
void A::overloaded(int) && {}
template <class T> int A::t(T) { return 1; }
template <> int A::t(char) { return 1; }
int A::s = 1;
int A::In::f() { return 1; }
A::operator int() { return 1; }
int N::f(int) { return 1; }
int N::e = 1;
int N::in_inline() { return 1; }
int N::befriended(Friend) { return 1; }
template <class T> int Z<T>::f() { return 1; }
template <class T> int Z<T>::s = 1;
template <class T> template <class U> int Z<T>::t(U) { return 1; }
template <class T> Z<T>::Z() {}
template <class T> int Z<T*>::p() { return 1; }
int Z<int>::i() { return 1; }
template <> int Z<char>::f() { return 1; }
namespace Outer {
namespace Inner { template <class T> bool variable = false; int plain(int); }
using Inner::variable;
using Inner::plain;
}
template <> bool Outer::variable<int> = true;
int Outer::plain(int) { return 1; }  // error
