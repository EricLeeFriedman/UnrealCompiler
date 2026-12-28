// predefines: #define __STDC_VERSION__ 201710L
// C99 took away declaring a function by calling it, and a function pointer takes a function of its own type.
int twice(void) {
    return later(1) + later(2);                 // error
}
int later(int x) { return x; }
void library(void) { char* p = malloc(1); }     // error
void own(void) { __debugbreak(); __builtin_abort(); }

void of_float(void (*p)(float));
void of_int(int);
int returns_int(void);
int any();
void wrong(void) {
    of_float(of_int);                           // error
    void (*a)(float) = of_int;                  // error
    void (*b)(void) = returns_int;              // error
    void (*c)(char*);
    c = of_int;                                 // error
}
typedef enum { A } E;
void right(void) {
    void (*a)(int) = of_int;
    void (*b)(E) = of_int;
    int (*c)(int) = any;
    int (*d)() = returns_int;
    void (*e)(const int) = of_int;
    void* f = of_int;
    a = (void (*)(int))of_float;
    a = 0;
}
