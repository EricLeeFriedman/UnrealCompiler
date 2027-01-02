template <class T> struct A {};
struct C {
    template <class T> void m(T*, int&);
    template <class T> void n(const A<T>&, A<int>&);
    template <class T> void o(T);
    void o(float, float);
    template <class... Ts> void p(Ts...);
    template <class T> T* q(const T&) const;
};
template <class T> void C::m(T*, float&) {} // error
template <class T> void C::n(const A<T>&, A<float>&) {} // error
template <class T> void C::o(T, T) {} // error
template <class... U> void C::p(U...) {}
template <class U> U* C::q(const U&) const { return nullptr; }
void C::o(float, float) {}
