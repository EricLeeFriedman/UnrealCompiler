// What is wrong in a class template's own operator= is said where "a = b" calls it.
template<class T> struct W {
    W& operator=(const W&) { int a[sizeof(T) - 8 ? -1 : 1]; (void)a; return *this; }    // error
};
template<class T> struct V {
    V& operator=(const V&) { int a[sizeof(T) - 4 ? -1 : 1]; (void)a; return *this; }
};
void use(W<int>& a, W<int>& b, V<int>& c, V<int>& d) {
    a = b;
    c = d;
}
