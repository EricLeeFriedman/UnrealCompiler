/* Mistakes common in C: members, "->", structures, values of "void", returns and initializers of static storage. */
struct S { int a; }; struct T { int a; }; int g(void); void v(void); int x;
void f1(struct S s) { s.b = 1; }  // error
void f2(struct S s) { s->a = 1; }  // error
void f3(void) { struct S s; struct T t; s = t; }  // error
void f4(void) { struct S s = 1; }  // error
void f5(void) { int i; i = v(); }  // error
void f6(void) { return 1; }  // error
int b1 = x;  // error
int b2 = g();  // error
void f7(void) { static int y = x; }  // error
int b3 = 1; int b3 = 2;  // error
int b4[-1];  // error
int b5[x];  // error

struct S ok_s; const int ci = 1; int ok1 = ci; int *ok2 = &x; int ok3[2] = {1, sizeof x}; int ok4 = sizeof(struct S) + 1; void (*ok5)(void) = v; int ok6; int ok6 = 1; extern int ok7; int ok7 = 2;
union U { int i; float f; };
void use(void) { struct S a = ok_s, b; b = a; int n = ok_s.a; struct S *p = &a; p->a = n; static struct S *q = &ok_s; (void)q; }
void none(void) { return v(); }
int some(void) { return g(); }
