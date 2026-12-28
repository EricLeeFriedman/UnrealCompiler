// Operands no operator takes, in a member of a class template, show when the member is used with them.
struct Plain {
    int v;
};

template <typename T>
struct Combine {
    void add(T a, T b) {
        a + b; // error
    }
    void never_called(T a, T b) {
        a + b;
    }
};

void bad(Combine<Plain> c, Plain p) {
    c.add(p, p);
}

void good(Combine<int> c) {
    c.add(1, 2);
}
