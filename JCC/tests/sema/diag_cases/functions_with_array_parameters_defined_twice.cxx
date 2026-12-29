void h(int a[10]) {}
void h(int *a) {}                                                // error
void i(int a[]) {}
void i(int a[]) {}                                               // error
struct A;
void j(A a[2]) {}
void j(A *a) {}                                                  // error
void k(int (&a)[3]) {}
void k(int (&a)[4]) {}
void l(int a[][3]) {}
void l(int a[][4]) {}
void m(int (*fp)(int a[10])) {}
void m(int (*fp)(int *)) {}                                      // error
struct C { void f(char s[4]) {} void f(int s[4]) {} };
void n(int a[10]);
void n(int *a) {}
