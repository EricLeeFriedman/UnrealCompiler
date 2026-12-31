// "Misspelt* p = x;" declares p: one error, and none for what uses p.
struct A {
    int f;
};
A g[3];
struct Range {
    A* begin();
    A* end();
};
struct Base {
    int Mask;
    int Flags;
};
template <class T>
struct Derived : T {
    int m() {
        Mask * Flags;
        int x = Mask * Flags;
        return x;
    }
};
void h(Range r) {
    Unk* p = g;  // error
    p->f = 1;
    Unk& q = g[0];  // error
    q.f = 1;
    const Unk* s = g;  // error
    s->f = 1;
    for (Unk* x : r)  // error
        x->f = 1;
}
