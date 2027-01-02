typedef int A[2];
_Atomic A y; // error
_Atomic int z[2];
typedef _Atomic int AI;
AI w[3];
void f(int a) {
    int c = __builtin_choose_expr(a, 1, 2); // error
    int d = __builtin_choose_expr(sizeof(int) == 4, 1, 2);
}
#if __has_include(<stddef.h>)
#endif
int g = __has_include("x"); // error
#if __has_constexpr_builtin("__builtin_fmax") // error
#endif
