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
