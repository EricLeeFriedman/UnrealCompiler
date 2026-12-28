/* C: the number of arguments, a structure or "void" where a number is needed, and addresses known only when running. */
struct S { int a; }; int f(int); void v(void); int k(); int m(int, ...); struct S gs(void); int x; typedef void (*FP)(int); FP fp;
void a1(void) { f(); }  // error
void a2(void) { f(1, 2); }  // error
void a3(void) { v(1); }  // error
void a4(void) { fp(1, 2); }  // error
void a5(struct S s) { f(s); }  // error
int r1(struct S s) { return s; }  // error
struct S r2(void) { return 1; }  // error
int r3(void) { return v(); }  // error
void c1(struct S s) { if (s) x = 1; }  // error
void c2(struct S s) { while (s) {} }  // error
void c3(struct S s) { for (; s;) {} }  // error
void c4(struct S s) { x = s ? 1 : 2; }  // error
void o1(struct S s) { x = !s; }  // error
void o2(struct S s) { x = s + 1; }  // error
void o3(struct S s) { x = s == s; }  // error
void o4(struct S s) { s++; }  // error
void o5(struct S s) { s += 1; }  // error
void s1(void) { int l; static int* p = &l; }  // error
void s2(int l) { static int* p = &l; }  // error
void s3(void) { int a[2]; static int* p = a; }  // error

void ok(struct S s) { k(); k(1, 2); m(1); m(1, 2, 3); f(1); v(); fp(1); x = s.a + 1; s = gs(); if (s.a) x = -s.a; s.a++; }
struct S ok2(struct S s) { return s; }
void ok3(void) { static int y; static int* p = &y; static int* q = &x; static void (*r)(void) = v; static char* z = "a"; return v(); }
