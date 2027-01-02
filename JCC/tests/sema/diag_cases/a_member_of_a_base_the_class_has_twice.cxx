// "A::v" in a class with two A: which one is meant is not said.
struct A { int v; static int s; };
struct X : A {};
struct Y : A {};
struct D : X, Y {
    void g() { A::v = 1; } // error
    void h() { A::s = 1; int n = sizeof(A::v); }
};
struct E : X { void g() { A::v = 1; } };
struct V1 : virtual A {};
struct V2 : virtual A {};
struct F : V1, V2 { void g() { A::v = 1; } };
