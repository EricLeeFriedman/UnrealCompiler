typedef struct { int g() { return 1; } void f(); } F;
void F::f() {}
int use_f() { F a; a.f(); return a.g(); }
