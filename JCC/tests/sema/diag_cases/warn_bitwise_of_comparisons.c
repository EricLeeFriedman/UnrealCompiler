// flags: -Werror -Wbool-operation
// In C a comparison and "!" are truth values too, a volatile read is an effect, and a "const" function has none.
_Bool f(void); _Bool g(void); _Bool cf(void) __attribute__((const)); _Bool pf(void) __attribute__((pure));
void t(_Bool a, int* p, volatile int* q) {
    _Bool r;
    r = f() & !g();  // error
    r = f() & (*q == 42);  // error
    r = f() & (*p == 42);
    r = f() & (int)g();
    r = cf() & cf();
    r = pf() & g();
    r = a & !g();
}
