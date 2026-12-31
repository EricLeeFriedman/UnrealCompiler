// predefines: #define __STDC_VERSION__ 202311L
typedef typeof(nullptr) nullptr_t;
struct A { int a; };
void f(nullptr_t n, int i, float x, int *p) {
    n = nullptr;
    n = 0;
    p = n;
    _Bool b = n;
    (void)(n == nullptr);
    (void)(n != p);
    (void)(n == 0);
    (void)(n == false);
    (void)(1 ? n : p);
    (void)(int *)n;
    (void)(_Bool)n;
    (void)(nullptr_t)n;
    (void)(n < nullptr);                                            // error
    (void)(1 != nullptr);                                           // error
    (void)(n + 1);                                                  // error
    (void)(0 ? nullptr : 0);                                        // error
    (void)(nullptr_t)12;                                            // error
    (void)(nullptr_t)p;                                             // error
    (void)(float)n;                                                 // error
    i = n;                                                          // error
    n = i;                                                          // error
    x = nullptr;                                                    // error
}
static_assert(nullptr == 0);
static_assert(nullptr <= 0, "");                                    // error
void g(void) {
    nullptr_t a = (void *)0;
    a = (void *)0;
    g2: a = (int *)0;                                               // error
}
void h(nullptr_t n) { n = false; }
