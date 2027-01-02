// The one overload that takes a call is read for errors when its return type cannot be told from its body.
template<class T> auto member(T* p) -> decltype(p->m) { return p->m; }
struct Has { int m; };
struct T {
    template<class A> decltype(auto) get(A a) const& { return member(a); }  // error
    template<class A> decltype(auto) get(A a) && { return member(a); }
};
template<class A> decltype(auto) two(A a, int) { return member(a); }
template<class A> decltype(auto) two(A a) { return member(a); }  // error
struct U {
    template<class A> decltype(auto) get(A a) const& { return member(a); }
    template<class A> decltype(auto) get(A a) && { return member(a); }
};

void f(int* no, short* neither, Has* yes) {
    T t;
    t.get(no);
    two(neither);
    U u;
    u.get(yes);
}
