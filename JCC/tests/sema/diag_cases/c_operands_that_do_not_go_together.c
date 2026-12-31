struct T { int a; } t; int *ip, *iq; float fl; int i; int arr[3]; void v(void);
void a(void) { ip += iq; }                                           // error
void b(void) { i = (ip < 1.0); }                                     // error
void c(void) { i = i ? t : 1; }                                      // error
void d(void) { i = i ? ip : fl; }                                    // error
void e(void) { i = 1.0 >= ip; }                                      // error
void ok(void) { i -= 0; ip -= 1; ip += i; i = ip - iq; i = ip == iq; i = ip < iq; i = i ? t.a : 1; t = i ? t : t; ip = i ? ip : 0; ip = i ? arr : iq; i ? v() : v(); i ? v() : (void)t.a; }
