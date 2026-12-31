// flags: -Werror -Warray-parameter
void f1(int a[]);
void f1(int a[2]);  // error
void f2(int a[3]);
void f2(int a[2]);  // error
void f3(int a[2]);
void f3(int a[2]);
void f4(int* a);
void f4(int a[2]);
void f5(int a[]);
void f5(int* a);
void g(int n, int a[*]);
void g(int n, int a[n]);  // error
void h(int a[*]);
void h(int a[]);
void same(int a[2]);
void same(int a[0x2]);
#pragma clang diagnostic ignored "-Warray-parameter"
void f1(int a[5]);
