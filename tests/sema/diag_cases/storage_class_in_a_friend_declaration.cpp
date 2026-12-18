class A {
    friend static class B;  // error
    friend extern class C;  // error
    friend mutable class F;  // error
    friend class D;
    friend inline void f() {}
};
