// predefines: #define __STDC_VERSION__ 201710L
// "restrict" on no object pointer, lengths that must be constant, "()" after a prototype, and other things C++ has.
int restrict ir;                                      // error
void (*restrict fp)(void);                            // error
int *restrict ok;
typedef int *P;
struct S { P restrict p; int *restrict q[2]; };
void g(int *restrict p, int a[restrict], char *restrict *q);
void h(int a...);                                     // error
void blapp(int);
void blapp() {}                                       // error
void fine(int);
void fine();
void f(int n) {
    int a[n];
    static int s[n];                                  // error
    struct T { int m[n]; } t;                         // error
    int v[n] = {0};                                   // error
    int u[n] = {};
    int w[];                                          // error
    extern int e[];
    int c[] = {1};
    static int (*ps)[n];
    int x = int;                                      // error
}
