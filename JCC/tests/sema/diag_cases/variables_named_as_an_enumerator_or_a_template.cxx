enum E { a };
int a;                                                           // error
int b;
enum F { b };                                                    // error
template <class T> void f();
int f;                                                           // error
int g;
template <class T> void g();                                     // error
template <class T> struct A {};
int A;                                                           // error
enum class G { c };
int c;
namespace N { enum { d }; }
int d;
struct S { enum { e }; };
int e;
template <class T> int v = 0;
template <> int v<char> = 1;
template <class T> int v<T *> = 2;
template <class T> struct W { static int m; };
template <class T> int W<T>::m = 0;
extern int h;
int h;
enum { i };
void use() { int i; }
decltype(f<int>) *unused;
template <class T> using al = T;
int al;                                                          // error
void nothing();
void use2() { decltype(auto) x(nothing()); }                     // error
void use3() { decltype(auto) x = nothing(); }                    // error
int number();
void use4() { decltype(auto) x = number(); decltype(auto) y(number()); }
