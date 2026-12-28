extern int b[];
struct S { static int a[]; };
struct C { static int a[]; };
int C::a[4];
extern int e[];
int e[3];
int valid = sizeof(e) + sizeof(C::a) + sizeof(int[2]);
struct F { int x; int a[]; };
void v(int (&r)[2], int* p) { (void)sizeof(r); (void)sizeof(*p); (void)sizeof(p); }
int n1 = sizeof b; // error
int n2 = sizeof(S::a); // error
int n3 = sizeof(F::a); // error
void f(int (&r)[]) { (void)sizeof(r); } // error
void g(int (*p)[]) { (void)sizeof(*p); } // error
int h(F& f) { return sizeof(f.a); } // error
