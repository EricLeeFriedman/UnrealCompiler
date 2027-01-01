// flags: -Werror -Wreturn-stack-address
// What a pointer class keeps of an owner is part of -Wdangling-gsl: not said under -Wreturn-stack-address alone.
struct [[gsl::Owner]] O { O(); ~O(); };
struct [[gsl::Pointer]] P { P(); P(const O&); };
P f() { O o; return o; }
void g(P p) { p = O(); P q = O(); }
int& h() { int i = 0; return i; }  // error
