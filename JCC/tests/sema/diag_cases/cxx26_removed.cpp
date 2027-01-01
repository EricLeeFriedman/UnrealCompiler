// predefines: #define _MSVC_LANG 202400L
enum A { a = 1 };
enum B { b = 2 };
int f1() { return a + b; }  // error
bool f2() { return a == b; }  // error
double f3() { return a + 1.5; }  // error
int f4() { return a + 1; }
int f5() { return a == a; }
int arrays() { int x[2] = {}, y[2] = {}; return x == y; }  // error
int pointers() { int x[2] = {}, *p = x; return x == p; }

