// flags: -Warray-bounds -Wuninitialized -Wdangling
int ga[3]; bool cond(); [[noreturn]] void die(); constexpr bool W = false;
struct [[gsl::Owner]] O { char b[4]; O(); ~O(); const char* c() const [[clang::lifetimebound]]; };
struct N { char b[4]; N(); ~N(); const char* c() const [[clang::lifetimebound]]; };
int f4() { die(); return ga[4]; }
int f6() { for (;;) {} return ga[4]; }
int f7() { if (cond()) return 1; else return 2; return ga[4]; }
int f9() { do { return 1; } while (0); return ga[4]; }
int f11() { { return 1; } return ga[4]; }
int f12() { cond(); ga[0] = 1; (void)cond(); return ga[4]; } // error
void m() { int m2[2][3]; int* a = &m2[2][0]; (void)ga[3]; static_cast<void>(ga[3]); bool b = __builtin_constant_p(ga[4]); reinterpret_cast<char (&)[4]>(ga)[5] = 0; }
void s1() { int x = (x = 3, x + 1); int y = cond() ? (y = 1, y) : 2; }
struct C1 { int a; int b; C1() : a(b = 3), b(b) {} };
struct A { const char* v; A(O s) : v(s.c()) {} };
struct B { const char* v; B(N s) : v(s.c()) {} }; // error
