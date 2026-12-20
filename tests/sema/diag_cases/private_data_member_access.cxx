// A private data member used outside its class is an error; inside the class, in a class nested in it,
// where the class names a friend, or (protected) in a derived class, it is not.
struct A {
    int pub;
    A() : pub(0), priv(0), prot(0) {}
    int own() { return priv + prot; }
    struct Nested { int get(A& a) { return a.priv; } };
private:
    int priv;
protected:
    int prot;
};
struct D : A {
    int use() { return prot + pub; }
};
struct F {
    int get(F& f) { return f.secret; }
private:
    int secret;
    friend struct G;
};
struct G {
    int get(F& f) { return f.secret; }
};

void valid(A& a, D& d) {
    int x = a.pub + d.pub;
    (void)x;
}

void wrong(A& a, A* p, F& f) {
    int x = a.priv;     // error
    int y = p->priv;    // error
    int z = a.prot;     // error
    f.secret = 1;       // (F names a friend: not looked into)
    (void)x; (void)y; (void)z; (void)f;
}
