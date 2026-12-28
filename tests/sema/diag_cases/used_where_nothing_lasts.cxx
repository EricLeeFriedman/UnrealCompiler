// flags: -Wignored-attributes
struct __attribute__((used)) s1 { int a; }; // error
void f() { int b __attribute__((used)); (void)b; } // error
void g() { static int c __attribute__((used)); (void)c; }
typedef __attribute__((used)) int t1; // error
void p(int q __attribute__((used))); // error
struct M { int m __attribute__((used)); }; // error
int v __attribute__((used));
static int h __attribute__((used)) = 1;
void k() __attribute__((used));
struct Inline { static inline int m __attribute__((used)); __attribute__((used)) inline static int n; };
