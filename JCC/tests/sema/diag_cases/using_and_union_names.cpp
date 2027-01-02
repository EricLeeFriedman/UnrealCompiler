struct A { void operator()(); };
struct B { using A::operator(); }; // error
struct C : A { using A::operator(); };
template<class T> struct D { typedef int type; };
struct E { using typename D<int>::type; }; // error
struct F : D<int> { using typename D<int>::type; };
template<class T> struct G : D<T> {
    using typename D<T>::type;
    using typename D<T>::type; // error
};
void f(int x) {
    union { int x; }; // error
}
void g() {
    int y;
    union { int y; }; // error
}
void h(int z) {
    { union { int z; }; }
}
template<class T> void ends(T* p) { p->template ~T(); } // error
