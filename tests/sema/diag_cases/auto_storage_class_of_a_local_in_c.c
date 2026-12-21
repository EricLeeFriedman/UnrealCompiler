// "auto int x;" is the storage class of C before C23: a local, and no error.
int run(void) {
    auto int a = 3;
    static auto int b = 4;
    auto unsigned long c = 5;
    auto struct { int x; } s = {6};
    auto int main;
    main = 1;
    return a + b + (int)c + s.x + main;
}
