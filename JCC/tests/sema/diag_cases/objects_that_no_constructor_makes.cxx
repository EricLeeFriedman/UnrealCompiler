struct N {
    N(int);
};
struct Named {
    N n;
    int m[2];
    Named() : n(1) {}
};
struct Handed : N {
    using N::N;
    Handed(char* p) : Handed(1) { p = nullptr; }
};
struct FromBase : N {
    typedef N Base;
    FromBase() : Base(2) {}
    FromBase(int) : N{3} {}
};
struct Written {
    N n = 4;
    Written() {}
};
N good(1);
extern N elsewhere;
N bad;                    // error
struct Member {
    N n;
    Member() {}           // error
};
struct Derived : N {
    Derived() {}          // error
};
struct Virtual : virtual N {
    Virtual(int) : N(1) {}
};

template <class T> struct Holds {
    T value;
    Holds() {}            // error
    Holds(int) : value(1) {}
};
template <class T> void makes() {
    T one;                // error
    T two(1, 2);          // error
    T three(3);
    one = two;
    two = three;
}
template <class T> void unused() {
    T one;
}
void takes(int* p);
template <class T> void calls(T t) {
    takes(t);             // error
    takes(nullptr);
    takes(0);
}

void f() {
    N a;                  // error
    N b{1, 2};            // error
    N c[2];               // error
    N d(1);
    N* e = new N[2]{1, 2};
    a = d;
    b = d;
    c[0] = *e;
    Holds<int> fine;
    Holds<N> h;
    Holds<N> k(1);
    makes<N>();
    calls(3);
    try {
    } catch (N n) {
        a = n;
    }
}

// The base is the B outside, not A's.
struct A {
    struct B {
        B(char*);
    };
};
struct B {
    B(int);
};
struct C : A, B {
    C() : A(), ::B(1) {}
};
