// A constructor of an instance makes its table of virtual functions: their bodies are instantiated, as a delegate's with a lambda
// of the wrong parameters.
struct I { virtual void run() = 0; };
template <class F> struct D : I {
    F f;
    D(F x) : f(x) {}
    void run() override { f(1); } // error
};
template <class F> struct E : I {
    F f;
    E(F x) : f(x) {}
    void run() override { f(1); }
};
template <class F> struct T : I {
    F f;
    template <class G> T(G&& x) : f(x) {}
    void run() override { f(1); } // error
};
void g() {
    auto two = [](int, int) {};
    auto one = [](int) {};
    new D<decltype(two)>(two);
    new E<decltype(one)>(one);
    new T<decltype(two)>(two);
}
// A variable of a class never defined is told once, and nothing of the members used of it.
struct Never;
void h() {
    Never info; // error
    info.x = 1;
}
