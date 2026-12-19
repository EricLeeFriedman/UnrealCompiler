// A default argument may not use an earlier parameter, except where it is not evaluated.
static const int a = 10;
int g;
void f0(int a, int b = a) {} // error
void f1(int x, int y = sizeof(x)) {}
void f2(int x, int y = decltype(x)()) {}
void f3(int x, int y = x + 0) {} // error
void f4(int x, int y = ((void)x, 0)) {} // error
void f5(int x, int y = g) {}
struct S {
    int member(int i, int k = i); // error
};
