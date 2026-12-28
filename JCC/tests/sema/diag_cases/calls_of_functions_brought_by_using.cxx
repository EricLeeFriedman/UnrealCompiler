// Calls that a function of a class and a base's function brought in by a using-declaration take alike, and one of a function that is hidden.
struct Base {
    void f() const;
    void g(int);
    void h(int) const;
    void i(int, ...);
    template <class T> void j(T) const;
    template <class T> void k(T);
    static void l(int);
};
struct Derived : Base {
    using Base::f;
    using Base::g;
    using Base::h;
    using Base::i;
    using Base::j;
    using Base::k;
    using Base::l;
    static void f();
    void g(int) &&;
    void h(int) volatile;
    void i(int);
    template <class T> void j(T&&) const;
    template <class T> void k(T) &&;
    void l(int) &;
};
template <class T, class C> using MemberOf = T C::*;
template <class T, int N> using Array = T[N];
template <class T, class U> void member(MemberOf<U, T>);
template <class T> void array(const Array<T, 3>&);
template <class R, class A> void function(R (*)(A));
void uses(Derived d, int (&numbers)[3], int (&functions)(int)) {
    d.f();           // (the static one, which hides the other)
    d.g(1);          // error
    Derived().g(1);
    d.h(1);          // error
    d.i(1);          // error
    d.j(1);          // error
    d.k(1);          // error
    Derived().k(1);
    d.l(1);
    Derived().l(1);  // error
    member<int>(nullptr);      // error
    member<Derived>(nullptr);  // error
    array(numbers);
    array(functions);          // error
    function<int>(functions);
    function<int>(nullptr);    // error
}
