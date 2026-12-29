// predefines: #define __STDC_VERSION__ 201710L
// A block's array wants a length, and an "extern" one a constant length.
typedef int A[];
extern A all;
void f(int n) {
    extern int a[n];                                  // error
    extern int b[];
    A x;                                              // error
    A y = {1, 2};
    int *p;
    p = 0;
}
