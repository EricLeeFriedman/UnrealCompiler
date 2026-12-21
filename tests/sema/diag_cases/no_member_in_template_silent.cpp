// A member found at instantiation, or of a class not yet complete, is not reported in a template.
template <class T> struct Dep : T { void g() { Dep* d = this; d->member; } };
struct Plain;
template <class T> void use_incomplete(Plain* p) { p->anything; }
struct Plain { int later; };
struct Outer {
    struct In;
    void f(In* i) { i->x; }
    struct In { int x; };
    template <class T> void tf(In* i) { i->x; }
};
template <class T> struct Holder { struct Nest { int a; }; Nest n; void h() { n.a; } };
struct Base { int shared; };
template <class T> void derived(T* t) { struct Local : Base { int own; } l; l.shared; l.own; }
