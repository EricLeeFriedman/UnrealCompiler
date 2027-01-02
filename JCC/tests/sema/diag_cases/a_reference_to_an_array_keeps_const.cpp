// A reference to an array takes no "const" away.
void r() {
    const int ca[4] = {};
    int a[4];
    int (&x)[4] = ca;  // error
    int (&y)[4] = a;
    const int (&w)[4] = a;
    const int (&v)[4] = ca;
    (void)x, (void)y, (void)w, (void)v;
}
