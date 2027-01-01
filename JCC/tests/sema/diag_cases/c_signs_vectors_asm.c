typedef int T;
typedef double vector4double __attribute__((__vector_size__(32)));
typedef float vector8float __attribute__((__vector_size__(32)));
typedef float vector4float __attribute__((__vector_size__(16)));
void f(void) {
    _Bool signed;                                                   // error
    int signed ok;
    T signed x;                                                     // error
}
vector4float same(vector4double x) { return __builtin_convertvector(x, vector4float); }
vector8float wider(vector4double x) { return __builtin_convertvector(x, vector8float); } // error
vector8float number(double x) { return __builtin_convertvector(x, vector8float); } // error
void g(int a) {
    asm("nop" : : "r"((int)a));
    asm("nop" : : "rm"((int)a));
    asm("nop" : "=r"(a) : "i"((int)1));
    asm("nop" : : "m"((int)(a)));                                   // error
    asm("nop" : "=r"((unsigned)a));                                 // error
    asm("nop" : "+m"(((int)a)));                                    // error
}
void h(int a) {
    asm("nop" : : "o"((int)a));
    _Bool unsigned y;                                               // error
}
