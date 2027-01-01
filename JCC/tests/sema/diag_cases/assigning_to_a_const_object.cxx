// A const object is assigned to only by an operator= that is const.
struct S {
    S& operator=(const S&);
    S& operator=(const char*);
};
struct Proxy {
    const Proxy& operator=(int) const;
};
struct Base {
    const Base& operator=(long) const;
};
struct Derived : Base {
    using Base::operator=;
    Derived& operator=(const Derived&);
};
template<class T> struct Held {
    Held& operator=(const T&);
};
struct N {
    S s;
    Held<int> h;
};
void f(const N* p, const Proxy x, const Derived d, S s) {
    p->s = s;  // error
    p->s = "x";  // error
    p->h = 1;  // error
    x = 1;
    d = 1L;
}
