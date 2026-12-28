// A name declared nowhere, used where no function body is: a default member initializer, a
// default argument and the initializer of a namespace-scope variable.
int f();
struct S {
    int a = f();
    int b = g(); // error
    void m(int x = undecl + 0); // error
};
void h(int y = missing); // error
int k = absent; // error
