// An empty subscript, a class template with no arguments used as a value, and an unmatched ')' that
// takes no more than its own statement with it.
struct S { int operator[](int); };
template <class T> struct R {};
void g(int);
void empty_subscript(S s) { s[]; } // error
void template_value() { g(R); } // error
struct M { int size(); };
struct C { int total; M* m; void f(); void h(); };
void C::f() {
    for (int i = 0; i < 3; ++i) {
        total += m->size)(; // error
    }
    total = 0;
}
void C::h() {
    for (;;) { break; }
}
int C::missing = 1; // error
