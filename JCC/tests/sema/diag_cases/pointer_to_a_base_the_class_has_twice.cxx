// A pointer to a class does not become a pointer to a base that the class has more than one of.
struct A { int a; };
struct B : A {};
struct C : A {};
struct D : B, C {};
struct VB : virtual A {};
struct VC : virtual A {};
struct VD : VB, VC {};
struct E : VD, B {};
template <class T> struct Holder : T {};
struct F : Holder<B>, Holder<C> {};

void valid(D* d, VD* v, E* e, F* f) {
    B* b = d;
    A* through = b;
    A* one = v;
    VB* vb = e;
    A* chosen = static_cast<C*>(d);
    void* any = d;
    B* first = f;
    A* none = nullptr;
    one = v;
    (void)through; (void)one; (void)vb; (void)chosen; (void)any; (void)first; (void)none;
}

void wrong(D* d, E* e, F* f, const D* cd) {
    A* a = d;           // error
    a = d;              // error
    a = e;              // error
    a = f;              // error
    const A* c = cd;    // error
    (void)c;
}

A* returned(D* d) {
    return d;           // error
}

// The base named by the class itself is the one meant, as cl has it.
struct Direct : B, A {};
A* direct(Direct* d) { return d; }

template <class T>
void in_template(T* t) {
    A* a = t;
    (void)a;
}
