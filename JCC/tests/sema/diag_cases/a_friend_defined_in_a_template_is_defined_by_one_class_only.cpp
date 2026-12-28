template <class T> struct S {
    friend void f(int) {} // error
};
template <class T> struct Own {
    friend void g(Own) {}
    friend void h(T*) {}
    friend bool operator==(const Own&, const Own&) { return true; }
};
template <class T> struct Once {
    friend void once(int) {}
};
S<int> a;
S<char> b;
Own<int> c;
Own<char> d;
Once<int> e;
Once<int> again;
