// An assignment nothing takes beside an operator= deleted by its "requires", and a condition of a class with a template base.
struct Other {
    int z;
};
template <class T>
struct Opt {
    Opt();
    Opt(const Opt&);
    Opt& operator=(const Opt& o);
    Opt& operator=(const Opt& o) requires (sizeof(T) == 4) = default;
    Opt& operator=(const Opt& o) requires (sizeof(T) == 8) = delete;
    Opt& operator=(const T&);
    Opt& operator=(T&&);
};
template <class R>
struct Base {
    bool IsBound() const;
};
template <class R>
struct Delegate : Base<R> {};
template <class R>
struct Bound : Base<R> {
    explicit operator bool() const;
};
void f(Opt<int>& o, Other x, Delegate<int> d, Bound<int> b) {
    o = 1;
    o = o;
    o = x;  // error
    if (d) {  // error
    }
    if (b && d.IsBound()) {
    }
}
