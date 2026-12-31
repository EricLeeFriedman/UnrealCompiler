// flags: -Werror
__attribute__((annotate(1))) int a;  // error
__attribute__((annotate("x", 1))) int b;
__attribute__((warning(3))) void f(void);  // error
__attribute__((malloc)) void* g(void);
__attribute__((malloc(g))) void* h(void);  // error
