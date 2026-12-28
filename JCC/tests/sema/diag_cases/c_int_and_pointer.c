// predefines: #define __STDC_VERSION__ 201710L
// An integer is no pointer and a pointer no integer; a "void" function returns no value; "1f" is no number.
void take(int);
void none(void);
int *a = 5;                              // error
void f(int *p, int n) {
    int x = "s";                         // error
    int *q = n;                          // error
    take(p);                             // error
    q = 0;
    char *c = (1 - 1);
    _Bool b = p;
    return 1;                            // error
}
void g(void) { return none(); }
int h(int i) { return i ? none() : none(); }   // error
int k = 10f;                             // error
float l = 10.f + 1e3f;
#pragma clang diagnostic ignored "-Wint-conversion"
int *m = 5;
