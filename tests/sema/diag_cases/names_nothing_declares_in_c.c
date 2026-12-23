// A name that no declaration of a C file declares, wherever it stands.
struct S { int v; };
int bound[unknown];  // error
int prototype(int n, int a[unknown]);  // error
struct Members { int width : unknown; };  // error
enum E { one = unknown };  // error
int aligned __attribute__((aligned(unknown)));  // error

struct Later* pointer;
struct S designated = {.v = 1};
struct S old_designated = {v: 1};
int old_style(a, b) int a, b; { return a + b; }
int words(int c) {
    __label__ local;
    void* p = &&label;
    if (c) goto *p;
    goto local;
label:
    c = 1;
local:
    asm("nop" : [out] "=r"(c) : [in] "r"(c));
    return __builtin_offsetof(struct S, v);
}

void available_platforms(void) {
    if (__builtin_available(driverkit 19.1, *)) {
    }
}
