// A name that two bases of a class declare is ambiguous, however it is written: after "D::", in a lambda, as a type, an enumerator or a template. Not where both name one type, one static member or enumerator of a base that is there twice, a member of a virtual base, or where the class chooses one itself.
struct A { typedef int T; static int s; enum { e = 1 }; int x; int f(); static int g(); template<class U> void t(); struct N {}; };
struct B { typedef int T; static int s; enum { e = 2 }; int x; int f(); static int g(); template<class U> void t(); struct N {}; };
struct Other { typedef char T; };
struct D : A, B {};
struct Under : D { int mine; };

struct Valid : D { T it; int named() { return A::x + B::x + A::e + D::A::s; } };
struct V1 : virtual A {};
struct V2 : virtual A {};
struct V : V1, V2 { int ok() { return x + s + e + f() + V::s + V::e; } T t; };
struct Hides : virtual A { enum { e = 3 }; struct N { int own; }; };
struct Hidden : Hides, V1 { char three[Hidden::e == 3 ? 1 : -1]; N n; int own() { return n.own; } };
struct W1 : A {};
struct W2 : A {};
struct W : W1, W2 { T t; N n; int ok() { return s + e + g() + W::s + W::e; } };
struct Chooses : A, B { using A::x; using A::e; using A::f; using B::N; int ok() { return x + f() + Chooses::e; } N n; };
int valid(V v, W w) { return v.V::x + W::g() + w.s + (int)sizeof(D::T) + (int)sizeof(W::N); }

int static_member() { return D::s; } // error
int enumerator() { return D::e; } // error
int static_function() { return D::g(); } // error
int through_an_object(D d) { return d.e; } // error
int further_down() { return Under::e; } // error
int pointer_to_member() { int D::*p = &D::x; return p != nullptr; } // error
D::N of_a_type; // error
struct TwoTypes : A, Other { T member; }; // error
TwoTypes::T of_two_types; // error
void in_a_block() { typename D::N n; } // error
struct InALambda : D { int l() { return [this] { return x; }(); } }; // error
struct InSizeof : D { int l() { return sizeof(N); } }; // error
struct Twice : W1, W2 { int l() { return x; } }; // error
