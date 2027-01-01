int x[1.5]; // error
char b[1024.0]; // error
void f() { char s["s"]; } // error
struct S { int b : 2.5; }; // error
int y[0x1E];
int z[10u];
template <char* P> struct A {};
A<0> a; // error
template <int& R> struct B {};
B<1> b; // error
template <float N> struct C {};
C<1> c1; // error
C<true> c2; // error
C<1.0f> c3;
A<nullptr> a2;
template <auto V> struct D {};
D<1> d1;
D<1.5> d2;
