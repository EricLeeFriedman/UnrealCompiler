int x;
void f(int param) {
    static int s;
    int y;
    const int c = 2;
    struct Local {
        int a = x;  // plain-data-ok: a default member initializer is the case
        int b = s;  // plain-data-ok: a default member initializer is the case
        int c2 = y;  // plain-data-ok: a default member initializer is the case // error
        int d = c;  // plain-data-ok: a default member initializer is the case
        int e = param;  // plain-data-ok: a default member initializer is the case // error
    };
}
