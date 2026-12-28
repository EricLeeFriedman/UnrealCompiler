// flags: -Wextern-initializer -Wunevaluated-expression
void f(int n) {
    int array[n];
    (void)sizeof(*(n = 1, &array));
    (void)sizeof(n = 1);  // error
    (void)sizeof(int[++n]);
}
extern int initialized = 1;  // error
__private_extern__ int hidden = 1;
