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
#pragma clang diagnostic error "-Wint-conversion"
struct S { int member; };
enum E { Zero };
int *n0 = Zero;
int *n1 = sizeof(int) - sizeof(int);
int *n2 = (char)0;
char *n5 = '\0';
int *n3 = 'a';                           // error
int *n4 = 1 + 1;                         // error
void g2(struct S s, int *p, int v) {
    p = s.member;                        // error
    p = v * 2;                           // error
    p = sizeof(int);                     // error
}
int *n5 = -1;                            // error
int *n6 = !0;                            // error
int *n7 = 'b' - 'a';                     // error
int *n8 = 1 ? 0 : 5;
void g3(int *p, int v) {
    p = (1, v);                          // error
    p = v == 2;                          // error
    p = *p;                              // error
    p = 1 ? 0 : v;                       // error
    p = v > 0 ? 0 : 0;                   // error
    p = '\0';
    p = v = 1;                           // error
    p = v += 1;                          // left: GNU's "int += pointer" is a pointer
}
