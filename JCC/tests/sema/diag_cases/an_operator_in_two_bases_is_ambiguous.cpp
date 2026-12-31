// An operator that two unrelated bases declare is found in both, and the expression is an error whichever would fit. Not where the class has one of
// its own or brings them together with using-declarations, nor "=", which every class has.
struct A {
    int operator()(int) const;
    int operator+(int) const;
    int operator[](int) const;
    bool operator==(int) const;
    A* operator->();
    int operator~() const;
    int a;
};
struct B {
    int operator()(long) const;
    int operator+(long) const;
    int operator[](long) const;
    bool operator==(long) const;
    B* operator->();
    int operator~() const;
};
struct C : A, B {};
struct Both : A, B {
    using A::operator();
    using B::operator();
    using A::operator+;
    using B::operator+;
    int operator[](char) const;
};
int operator+(const C&, char);

int valid(Both b, C c, A a) {
    c = c;
    const C* at = &c;
    return b(1) + b(1L) + (b + 1) + b['a'] + a(1) + a->a + (a == 1) + c.A::operator()(1) + (at == nullptr);
}

int called(C c) { return c(1); }      // error
int added(C c) { return c + 'a'; }    // error
int indexed(C c) { return c[1]; }     // error
int compared(C c) { return c == 1; }  // error
int turned(C c) { return 1 == c; }    // error
int unary(C c) { return ~c; }         // error
int arrow(C c) { return c->a; }       // error
