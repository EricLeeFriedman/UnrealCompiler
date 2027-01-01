// A pointer to const is no constant; nor is a member read to initialize one. An overloaded member
// function and a captured name are told in a template and beside templates too.
struct S { int q; };
const S* Get();
int global;
struct C {
    unsigned long long M, Next;
    template<class T> void Register();
    void Register(int c);
    void Register(int c, int d);
    void B();
    template<class P> void H(P p);
};
void pointers() {
    const S* m = Get();
    const float f = 1.0f;
    int* const p = &global;
    const int n = 3;
    auto a = [] { return m->q; };  // error
    auto b = [] { return f; };  // error
    auto c = [] { return *p; };  // error
    auto d = [] { return n; };
    auto e = [m, f, p] { return m->q + f + *p; };
}
void C::Register(int c) {
    auto a = [c] { Register(c, 1); };  // error
    auto b = [this, c] { Register(c, 1); };
}
void C::B() {
    const unsigned long long L = M;
    auto x = [this](int a) {
        const unsigned long long r = (Next << L) | a;  // error
        return r;
    };
}
void used() { auto other = [](int InId) { return InId; }; }
template<class P> void C::H(P p) {
    auto a = [InId] {};  // error
    auto b = [this, p] {};
}
