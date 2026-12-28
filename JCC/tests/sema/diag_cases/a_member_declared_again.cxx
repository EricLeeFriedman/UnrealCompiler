struct A {
    int a;
    char a; // error
    void f(int);
    void f(const int); // error
    int f(int); // error
    void f(int) const;
    void f(long);
    void a(); // error
    static void g();
    void g(); // error
    void r() &;
    void r() &&;
    union {
        int u;
        int v;
    };
    int u; // error
    template <class T> void t(T);
    template <class T, class U> void t(T, U);
    operator int() const;
    operator long() const;
    operator int(); 
    friend void h(A);
    friend void h(A);
    enum { e };
    struct s {};
    int s;
};
struct B {
    B();
    B(int);
    B(); // error
    ~B();
    ~B(); // error
};
template <class T> struct C {
    void f(T);
    void f(int);
};
template struct C<char>;
int run() { return 0; }
