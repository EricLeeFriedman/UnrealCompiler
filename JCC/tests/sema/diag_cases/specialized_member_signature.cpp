template<class T>
struct A {
    void f(T);
    void f(T, int);
    T g(const T&) const;
};
template<> void A<int>::f(int) {}
template<> void A<int>::f(int, int) {}
template<> int A<int>::g(const int&) const { return 0; }
template<> void A<char>::f(int) {} // error
template<> void A<long>::f(long, char) {} // error
