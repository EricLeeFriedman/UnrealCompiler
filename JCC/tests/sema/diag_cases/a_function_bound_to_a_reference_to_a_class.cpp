struct M {};
void g();
const M& f() { return g; } // error
const M& r = g; // error
struct N { template <class F> N(F); };
N&& s = g;
void (&h)() = g;
