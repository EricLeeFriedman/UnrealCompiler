template <class T> struct B { protected: T* container; };
template <class It> int* get(It it) {
    struct A : It {
        A(It b) : It(b) {}
        using It::container;
    };
    return A(it).container;
}
int* g(B<int> x) { return get(x); }
