// A default argument followed by a parameter without one is wrong in a class template too.
template<class T> struct C {
    void f(int a = 1, T b);  // error
    C(T a = T(), int b);  // error
    void valid(T a, int b = 0);
};
template<class... T> void packs(int a = 1, T... b);
