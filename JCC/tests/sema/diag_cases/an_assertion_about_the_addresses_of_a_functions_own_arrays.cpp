// Numbers worked out from the addresses of a block's own arrays are constants; a pointer to one is not.
void ok() {
    int a[] = {0, 1, 2};
    int b[2];
    static_assert((a + 3) - a == 3, "");
    constexpr auto n = &a[2] - a;
    static_assert(n == 2 && a < a + 1, "");
    (void)b;
}
void bad() {
    int a[] = {0, 1, 2};
    static_assert((a + 3) - a == 4, ""); // error
}
void bad_pointer() {
    int a[] = {0, 1, 2};
    constexpr int* p = a; // error
    (void)p;
}
