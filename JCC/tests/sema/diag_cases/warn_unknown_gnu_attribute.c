// flags: -Werror -Wunknown-attributes
int a __attribute__((foobar));  // error
void b(void) __attribute__((unused, bogusattr));  // error
int c __attribute__((unused, __aligned__(8), __deprecated__("x")));
void d(const char* f, ...) __attribute__((__noinline__, always_inline, nothrow, format(printf, 1, 2), __cdecl__));
int k(int) __attribute__((const));
typedef int v4 __attribute__((vector_size(16), may_alias));
int e __attribute__((__mode__(__QI__), selectany));
__declspec(noinline) void f(void);
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunknown-attributes"
int g __attribute__((foobar));
#pragma clang diagnostic pop
#pragma GCC diagnostic ignored "-Wattributes"
int h __attribute__((foobar));
