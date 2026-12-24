void f(__declspec(selectany) int x);
int g(void (*cb)(int, const char*, ...) __attribute__((format(printf, 2, 3))));
void h(int*, ...) __attribute__((nonnull(3)));
int i() __attribute__((deprecated(("x"))));
int a __attribute__((format(1)));
int b __attribute__((constructor(1, 2)));
typedef int T __attribute__((format(1)));
void j(int*) __attribute__((unused));
