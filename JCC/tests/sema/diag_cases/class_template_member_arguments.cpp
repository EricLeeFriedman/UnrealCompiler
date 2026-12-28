struct A {}; struct B {};
template<class T> struct V { void Add(const T&); T& Get(); };
void g(V<A> va, V<int> vi, B b) {
    va.Add(b);                // error
    vi.Add(b);                // error
    int i = va.Get();         // error
}
