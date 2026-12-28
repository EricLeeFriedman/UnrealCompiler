struct S {
    operator constexpr int(); // error
};
struct Fine {
    constexpr operator int() const { return 0; }
};
void f() {
    (void)new constexpr int; // error
    (void)new const int(1);
}
