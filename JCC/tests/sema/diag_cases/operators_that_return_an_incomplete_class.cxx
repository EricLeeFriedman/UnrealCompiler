// An operator that is a function returns a value of a complete class, as a named call does.
struct A;
struct B {
    A operator!();
    A operator+(int);
    B& operator-();
};
void t(B b) {
    !b;          // error
    b + 1;       // error
    B& r = -b;
}
