// One failed declaration in a class or a namespace is one error: what follows is still inside, and no "}" is left over.
struct A {
    int i = ; // error
    bool b;
    struct B { int j : 1 : 2; int k; }; // error
    void f() { b = true; }
};
namespace N {
    int i = ; // error
    int j;
}
struct C {
    int x;
} // error
int after = N::j + sizeof(A) + sizeof(C);
