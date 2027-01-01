struct A;
struct Later;
template <class T> struct S {
    A a; // error
    A* p;
    A& r;
    static A s;
    A f(A x);
    void g() { A x; (void)x; } // error
    void h() { A* x = nullptr; extern A e; (void)x; }
};
template <class T> void f() { A x; } // error
template <class T> struct N { struct In; In* p; };
struct Base {};
struct Defined;
template <class T> struct B1 : A {}; // error
template <class T> struct B2 : Base, public A {}; // error
template <class T> struct B3 : Base, T {};
template <class T> struct B4 : Defined {};
struct Defined {};
template <class T> int s1() { return sizeof(A); } // error
template <class T> int s2() { return sizeof(A*) + sizeof(T) + sizeof(Defined); }
template <class T> struct Only;
template <class T> int s3() { return sizeof(Only<T>); }
template <class T> struct B5 : Only<T> {};
