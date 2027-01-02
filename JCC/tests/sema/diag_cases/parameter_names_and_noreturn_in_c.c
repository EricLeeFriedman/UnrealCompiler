// predefines: #define __STDC_VERSION__ 201710L
int foo(x) { return 0; } // error
int bar(x, y) int x; { return x; } // error
int baz(x) int x; { return x; }
int qux(x); // error
_Noreturn int v; // error
_Noreturn void w(void);
int (*f(x))(int) int x; { return 0; }
