template<class T> struct X0 { struct Inner; };
void f1() { X0<int>::Inner v; } // error
template<class T> struct X1 { struct Inner; };
template<> struct X1<int>::Inner {};
void f2() { X1<int>::Inner v; }
template<class T> struct X2 { struct Inner; };
template<class T> struct X2<T>::Inner { T m; };
void f3() { X2<int>::Inner v; }
struct X3 { struct type; };
template<class T> struct Y1 { typename T::type m; }; // error
Y1<X3> y1;
struct X4 { typedef void type; };
template<class T> struct Y2 { typename T::type m; }; // error
Y2<X4> y2;
template<class T> struct Y3 { typename T::type* m; };
Y3<X4> y3;
struct C1 { C1(const C1&) = delete; C1(); };
void f4() { C1 x; (void)static_cast<C1>(x); } // error
void g(const C1&);
void f5() { C1 x; g(C1(x)); } // error
void f6() { g(C1(C1())); }
struct C2 { C2() = default; private: C2(const C2&); };
C2 c2a;
C2 c2b = c2a; // error
void f7() { C2 a; const C2& b = a; }
struct V { int value; };
template<class T> void f8() { V::value = 1; } // error
template<class T> void f9() { int n = sizeof(V::value); auto p = &V::value; }
template<class T> struct Z : T { static void foo() override; }; // error
template<int N> struct A1 { char a[N > 0 ? N : -1]; }; // error
A1<0> a1;
template<int N> struct A2 { int a[N]; };
A2<2> a2;
