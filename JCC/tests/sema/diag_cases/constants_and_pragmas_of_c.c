#pragma comment(libary, "a") // error
#pragma comment(lib, "a")
int a;
_Static_assert(a, ""); // error
_Static_assert(sizeof(a) == 4, "");
#if __has_warning(-Wfoo) // error
#endif
#if __has_warning("-Wfoo")
#endif
void f(void) {
    (void)L'ab'; // error
    (void)'ab';
}
#define KIND lib
#pragma comment(KIND, "a")
#define constant(x) (sizeof(int) == sizeof(*(8 ? ((void*)((long long)(x) * 0ll)) : (int*)8)))
int g(int b) { return __builtin_choose_expr(constant(b), 1, 2); }
