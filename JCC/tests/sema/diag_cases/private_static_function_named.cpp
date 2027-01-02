class C { static void f(); static void g(); };
void h(bool c) {
    auto p = C::f; // error
    (c ? C::f : C::g)(); // error
    void (*q)() = c ? C::f : nullptr; // error
    *C::f; // error
    &C::f; // error
    C::f(); // error
}
struct B { static void f(); };
class D : private B { public: using B::f; };
void k() { auto p = D::f; }
