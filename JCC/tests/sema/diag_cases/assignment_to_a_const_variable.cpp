const int g = 1;
void f(const int p, int q, const int* r, int* const s) {
    int a = 0;
    const int b = 2;
    a = 3;
    q += 1;
    r = &a;
    b = 4;  // error
    p = 5;  // error
    g += 1;  // error
    s = &a;  // error
    *s = 1;
}
