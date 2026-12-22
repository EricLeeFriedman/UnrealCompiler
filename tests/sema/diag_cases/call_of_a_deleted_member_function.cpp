// A call of the one member function that can be meant, declared "= delete", is an error.
struct S {
    void h() = delete;
    void f() = delete;
    void ok(int) {}
    void ok2(int) = delete;
    void ok2(double) {}
    void g() { f(); }   // error
    void g2() { h(); }  // error
    void g3() { ok(1); ok2(1.5); }
    static void st() = delete;
};
void k(S& s) { s.h(); }    // error
void k2(S* s) { s->f(); }  // error
void k3(S& s) { s.ok(2); s.ok2(2.5); }
template <class T> struct Tpl { void del() = delete; void use() { del(); } };
