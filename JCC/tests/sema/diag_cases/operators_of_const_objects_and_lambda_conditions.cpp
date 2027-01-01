// "+=" of a const object of a class template declared ahead of its definition, and what a lambda's
// range-fors and conditions drop or cannot take.
template<typename T> struct V;
using Vd = V<double>;
template<typename T> struct V {
    T x;
    V operator+=(const V&);
};
template<typename T> struct A {
    T* d;
    const T* begin() const;
    const T* end() const;
};
struct E {
    int n;
};
void f(const Vd v) {
    v += v;  // error
}
void g() {
    Vd w{};
    w += w;
    auto l = [](const A<E>& a) {
        for (E& e : a) {}  // error
        for (const E& e : a) {}
    };
}
