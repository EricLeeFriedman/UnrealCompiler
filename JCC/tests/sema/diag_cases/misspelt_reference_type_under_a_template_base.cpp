// "Misspelt& r = f();" in a member of a class with a template-id base: one error, and the name is declared.
template <class T> struct B { int q; };
struct M : B<M> {};
struct W : M {
    int rows;
    void f();
    void g(int);
};
void W::f() {
    Rowx& NewRow = rows; // error
    NewRow = 1;
    { const Rowy& c = rows; c.size(); } // error
}
void W::g(int a) {
    int b = a & rows;
    int* p = &b;
    *p * rows;
    b && (rows = a);
}
