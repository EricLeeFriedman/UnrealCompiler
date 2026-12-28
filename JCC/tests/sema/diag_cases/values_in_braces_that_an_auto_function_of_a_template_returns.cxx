// What "return It{...};" gives is checked once, where the body is, and not while the function's result is being found.
template <class V> struct It { V* v; int n; It(V& a, int b) : v(&a), n(b) {} };
template <class V> struct Base {
    explicit operator bool() requires requires(V& v) { v.end(); } { return true; }
};
struct Plain : Base<Plain> { auto end() { return It{*this, 0}; } };
template <class T> struct View : Base<View<T>> {
    T t;
    auto end() { return It{*this, 0}; }
    auto bad(int* p) { return It<View>{*this, p}; } // error
};
template <class V> concept Ends = requires(V& v) { v.end().n; };
static_assert(Ends<View<int>> && Ends<Plain>);
int use(View<int>& v) { return v.end().n + (v ? 1 : 0) + v.bad(nullptr).n; }
