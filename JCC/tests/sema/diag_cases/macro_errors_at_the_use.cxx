// A mistake in what a macro is given is told where the macro is used.
#define CHECKF(e, ...) do { if (!(e)) {} } while (0)
void f() { CHECKF(); } // error
void g(int x) { CHECKF(x > 0; "a"); } // error
struct S { int a; };
