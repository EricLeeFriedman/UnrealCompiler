// What names a member that is defined but not declared is not told again.
struct C { int f(int x) const; int g(); static void h(); };
int C::fRenamed(int x) const { return x; } // error
int C::g() { int a = fRenamed(1); return this->fRenamed(2) + a; }
void C::hRenamed() {} // error
void (*p)() = &C::hRenamed;
void k() { C c; c.other(); } // error
