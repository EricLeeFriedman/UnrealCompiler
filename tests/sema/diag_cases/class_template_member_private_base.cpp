struct B {};
struct D : private B {};
struct P : B {};
struct F : private B { friend void friendly(); };
template <class T> struct V { void Add(const T&); void Put(T*); void Two(const T&, int); void Two(const T&, const char*); };
void f(V<B> v, D d, P p) {
    v.Add(d);        // error
    v.Put(&d);       // error
    v.Two(d, 1);     // error
    v.Add(p);
    v.Put(&p);
    v.Two(p, "x");
}
void friendly() { V<B> v; F f; v.Add(f); }
struct In : private B { void g(V<B> v) { v.Add(*this); v.Put(this); } };
