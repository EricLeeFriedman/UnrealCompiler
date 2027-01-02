void* operator new(unsigned long long, void* p);
template<class T> struct Arr {
    template<class... A> void Emplace(void* m, A&&... a) { ::new (m) T(static_cast<A&&>(a)...); }  // error
};
void bad(void* m, int* p, Arr<int*>& x) { x.Emplace(m, p, 0); }
void good(void* m, int* p, Arr<int*>& x, Arr<int>& y) { x.Emplace(m, p); x.Emplace(m); y.Emplace(m, 1); y.Emplace(m); }
