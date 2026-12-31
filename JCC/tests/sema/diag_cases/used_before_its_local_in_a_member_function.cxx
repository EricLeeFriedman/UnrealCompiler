// A name that another class has as a member, used before the local of that name.
struct O { double h; };
void g(double);
struct S { void f(); void valid(); double w; };
void S::f() { g(h); const double h = 1; (void)h; } // error
void S::valid() { g(w); double h = 1; g(h); }
struct T : O { void f() { g(h); } };
