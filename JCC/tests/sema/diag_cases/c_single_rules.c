typedef __builtin_va_list list;
void junk(int, ...);
void __builtin_va_end(__builtin_va_list);                      // error

void args(int n, ...) {
    list ap;
    __builtin_va_start(ap, n);
    (void)__builtin_va_arg(ap, int);
    (void)__builtin_va_arg(ap, void);                          // error
    junk(1, 2, "a");
    junk(1, (void)0);                                          // error
    __builtin_va_end(ap);
}

int *preserved(int *p) {
    (void)__builtin_preserve_access_index(&p[1], 1);           // error
    return __builtin_preserve_access_index(&p[1]);
}

typedef __typeof((int *)0 - (int *)0) word;
union U { int i; };
union U u[1];
struct Small { short n; };
struct Wide { word n; };
struct Wide fits = {(word)u};
struct Small cut = {(word)u};                                  // error

void statics(void) {
    int *a[1] = {({ static int x = 1; &x; })};
    static int *b[1] = {({ static int x = 2; &x; })};          // error
    static int c = ({ 1; });
}

void attributes(int x) {
    [[clang::likely]] int y = 1;                               // error
    int z[10] [[maybe_unused]];                                // error
    int w [[maybe_unused]];
    if (x) [[clang::unlikely]] {}
    goto done;
    [[clang::unlikely]] done:                                  // error
    [[clang::likely]] x = 1;
}
