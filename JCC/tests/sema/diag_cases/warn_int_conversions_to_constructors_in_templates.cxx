// flags: -Werror -Wimplicit-int-conversion
// Arguments of a constructor that the parameters have no part in, in a template's instance.
struct RB { RB(int* t, int a, short s = -1); };
struct P { RB t[4]; };
struct Builder { template <class U> U* Alloc() { return nullptr; } };
template <class PS> void f(Builder& g, int i, short u) {
    P* q = g.Alloc<P>();
    q->t[0] = RB(nullptr, 1, i); // error
    RB local(nullptr, 1, i); // error
    q->t[1] = RB(nullptr, 1, u);
}
void use(Builder& g) { f<int>(g, 1, 2); }
