struct S { void m(); void r() &&; void l() &; int operator[](int); };
S make();
struct V { V(char); };
void h(V);
void f(const S cs, volatile S vs, S s, int i, int* p) {
    cs[1];                  // error
    vs.m();                 // error
    s.r();                  // error
    make().l();             // error
    S{}.l();                // error
    h({i});                 // error
    V v{i};                 // error
    V w = {i};              // error
    bool b{p};              // error
    bool c = {p};           // error
}
