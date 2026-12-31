// A constant named for its value alone is not captured, so a default capture's closure does not hold it.
void ok() {
    const int i = 42;
    auto l = [=] { return i + i; };
    static_assert(sizeof(l) == 1, "");
    int n = 1;
    auto held = [n] { return n; };
    static_assert(sizeof(held) == 4, "");
}
void bad() {
    int n = 1;
    auto held = [=] { return n; };
    static_assert(sizeof(held) == 8, ""); // error
}
