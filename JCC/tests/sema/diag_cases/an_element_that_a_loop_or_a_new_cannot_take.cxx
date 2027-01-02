// A reference or a value that an iterator's element cannot make, and one value from a pack that the object "new" makes cannot take.
using size_t = decltype(sizeof 0);
void* operator new(size_t, void* at) noexcept { return at; }
struct S {};
struct Numbers {
    struct Place {
        int* p;
        int& operator*() const { return *p; }
        Place& operator++() { ++p; return *this; }
        bool operator!=(Place other) const { return p != other.p; }
    };
    int a[2];
    Place begin() { return Place{a}; }
    Place end() { return Place{a + 2}; }
};
void loops(Numbers n) {
    for (float& x : n) (void)x;  // error
    for (S x : n) (void)x;  // error
    for (float x : n) (void)x;
    for (int& x : n) (void)x;
    for (const float& x : n) (void)x;
}
template <class A> A&& pass(A& a) { return static_cast<A&&>(a); }
template <class T, class... A> void make(void* m, A&&... a) { ::new (m) T(pass<A>(a)...); }  // error
void wrong(void* m) { make<int*>(m, 5); }
template <class T, class... A> void made(void* m, A&&... a) { ::new (m) T(pass<A>(a)...); }
void valid(void* m, int* p) {
    made<long>(m, 5);
    made<int*>(m, p);
    made<int>(m);
}
