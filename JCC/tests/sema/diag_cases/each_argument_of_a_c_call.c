struct S { int v; };
void g(int *k, int d);
void h(int d, int *k);
void f(float x, struct S s) {
    g(x, 1); // error
    g(s, 1); // error
    h(0, x); // error
    g(0, x);
}
