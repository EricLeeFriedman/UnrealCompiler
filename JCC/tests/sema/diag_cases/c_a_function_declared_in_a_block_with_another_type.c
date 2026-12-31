int eli(float x);
int eli2(int x);
int same(int x);
void g(void) { int eli(int); }                                       // error
void h(void) { char eli2(int); }                                     // error
void ok(void) { int same(int); int eli(float); int other(char); int eli2(); same(1); }
void ok2(void) { extern int same(int x); int later(int); }
int later(int x) { return x; }
