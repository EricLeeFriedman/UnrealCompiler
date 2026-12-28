// Forms no compiler takes: a throw after "__extension__", a storage class where an exception
// specification lists types, and a variable named as an operator function.
void f() { __extension__ throw 1; } // error
void g() throw(static); // error
int x[3];
void h() { for (auto operator new : x) {} } // error
