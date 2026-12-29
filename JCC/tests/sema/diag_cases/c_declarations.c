// predefines: #define __STDC_VERSION__ 201710L
// Designators of what is not there, and declarations C does not have.
struct S { int a[2]; struct { int x; } in; union { int u; float g; }; };
struct S ok = { .a[1] = 2, .in.x = 1, .u = 1 };
struct S b = { .nothing = 1 };                  // error
int c[2] = { [2] = 1 };                         // error
int d[] = { [-1] = 1 };                         // error
struct M { int f(void); };                      // error
struct N { int (*f)(void); };
int (*e[3])(void);
typedef void F(void);
F g[3];                                         // error
static int h;
int h;                                          // error
static int i;
extern int i;
void j(void) {
    int k[-1];                                  // error
    extern int l = 1;                           // error
}
