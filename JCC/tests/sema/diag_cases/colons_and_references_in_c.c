struct L { int a; };
void f(struct L* z, int v) {
    z::a = v; // error
}
void g(int& v) {} // error
void h(void) {
    int x = 0;
    int& r = x; // error
    x & x;
    (void)(x && x);
}
