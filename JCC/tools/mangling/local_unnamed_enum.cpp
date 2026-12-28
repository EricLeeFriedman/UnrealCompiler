// The names of function templates given an enum declared in a function that has no name
// ("enum { A = 1 };"), beside one that has, and in a function that is itself a template.
template <class T> int f(T v) { return int(v); }
template <class T> struct W { T v; };

int one() {
    enum { A = 1, B = 2 };
    enum Named { C = 3 };
    return f(A) + f(C) + f(W<decltype(B)>{B}.v);
}

int two() {
    enum { D = 4 };
    return f(D);
}

template <class U> int three(U u) {
    enum { E = 5 };
    return f(E) + f(u);
}

int four() { return three(1); }
