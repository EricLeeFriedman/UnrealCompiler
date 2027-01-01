// A default argument of a member function names no member that needs an object, wherever the member is declared.
struct B { void f(int a = y); int y; };  // error
struct X { int m; void f(int d = m); };  // error
struct Z { static int n; void f(int a = n); void g(int b = sizeof(w)); int w; };
int y2;
struct W { void f(int a = ::y2); int y2; };
