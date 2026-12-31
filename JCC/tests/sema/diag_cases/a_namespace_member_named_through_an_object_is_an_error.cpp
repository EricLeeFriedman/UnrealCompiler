// "p->N::x" names x of namespace N, which is a member of no class. A class of N is another thing.
namespace N {
struct A { int f() { return 1; } int x; };
template <int> void foo() {}
int v;
}
struct B : N::A {};
int ok(B* p, B& b) { return p->N::A::f() + b.N::A::x + p->::N::A::f(); }
void bad(N::A* p) {
    p->N::foo<0>; // error
}
int bad2(B& b) { return b.N::v; } // error
