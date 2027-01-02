// "using A::x; using B::A::x;" names one thing twice; two classes of one name do not.
struct A { A(int); int x; void f(); };
struct B : A {
    using A::A;
    using B::A::A; // error
};
struct C : A {
    using A::x;
    using C::A::x; // error
    using A::f;
};
struct D : C { using C::f; using A::x; };
namespace N { struct A { void g(); }; }
namespace M { struct A { void g(int); }; }
struct E : N::A, M::A { using N::A::g; using M::A::g; };
struct F : N::A {
    using N::A::g;
    using ::N::A::g; // error
};
