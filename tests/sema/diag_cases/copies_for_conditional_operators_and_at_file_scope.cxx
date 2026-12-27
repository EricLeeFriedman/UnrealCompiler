// An object that cannot be copied, one side of "?:" beside a value, or given to a constructor's by-value parameter at file scope.
struct M { M(); M(M&&); }; struct B { B(M); B(B&&); B(const B&) = delete; }; extern M gm; M& rm(); extern bool b;
B e1 = gm; // error
B e2(gm); // error
B e3{gm}; // error
void t8() { M m; { throw m; } }
void c1() { M x = b ? gm : M(); } // error
void c2() { b ? gm : M(); } // error
void c3() { b ? M() : gm; } // error
void c4() { b ? gm : rm(); }
void c5() { b ? gm : throw 1; }
void c6() { M m; b ? m : M(); } // error
