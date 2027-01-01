// A bracket too many or too few is told once: it does not move the end of the bodies around it.
struct S {
    int a;
    int f(int x) {
        if (x == 1) ) {  // error
            a = 1;
        }
        return h(x;  // error
    }
    int h(int x) {
        if (x == 1) {
            a = 1;
        } else if (} <= x) {  // error
            a = 2;
        }
        return a;
    }
    void g() { a = 1; }
};
void after(S& s) { s.g(); }
// (Brackets that match, more of them than are kept apart.)
struct Deep {
    int f(int x) { return ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((x)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))); }
    int g() { return f(1); }
};
int deep() { return Deep().g(); }
