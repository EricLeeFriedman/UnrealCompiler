// A private or protected member named in a template's body, in what depends on no parameter.
class C {
    int x;
    static int s;
    void f();
    template<class T> friend struct F;
};
class B {
protected:
    int p;
};
template<class T> void g1(C c) { c.f(); } // error
template<class T> int g2(C* c) { return c->x; } // error
template<class T> void g3() { C::s = 1; } // error
template<class T> struct D {
    C c;
    void g() { c.f(); } // error
};
template<class T> void g4(B b) { b.p = 1; } // error
template<class T> struct F {
    void g(C c) { c.f(); c.x = 2; }
};
template<class T> struct E : B {
    void g(E e, E* q) { e.p = 1; q->p = 2; p = 3; }
};
template<class T> void g5(T c) { c.pub(); }
