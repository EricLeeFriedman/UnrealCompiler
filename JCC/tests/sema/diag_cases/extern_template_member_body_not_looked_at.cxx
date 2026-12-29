// The body of a member defined outside its class, not inline, of an instance "extern template" declares is another object file's.
template <typename T> struct X {
    void f(T& t) { t = 1; } // error
    void h(T& t);
};
template <typename T> void X<T>::h(T& t) { t = 1; }
extern template struct X<int*>;
void use(X<int*> x, int* p) { x.f(p); x.h(p); }
