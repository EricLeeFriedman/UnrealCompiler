struct foo; void take(struct foo); void any(); void *p; float fl; void ptr(void *); void num(float);
void a(void) { ptr(fl); }                                   // error
void b(void) { num(p); }                                    // error
void c(void) { struct { void *q; float f; } s = { fl, p }; } // error
void d(void) { any(*(struct foo *)p); }                     // error
void e(void) { take(*(struct foo *)p); }                    // error
void f(void) { for (void g(void);;); }                      // error
void h(void) { for (static int i = 0;;); }                  // error
void i(void) { for (typedef int t;;); }                     // error
void j(void) { for (struct s { int i; };;); }               // error
void ok(void) { for (int i = 0, *q = 0; i < 1; ++i); for (register int k = 0;;); for (auto int m = 0;;); for (struct { int i; } s;;); for (enum { Z, T = 10 } n;;); for (void (*fp)(void);;); for (;;); ptr(p); num(1); num(fl); any(fl, p); }
