// flags: -Wunused-result
// A result thrown away of an overloaded operator that says nodiscard itself.
struct P { [[nodiscard]] friend int operator|(int, P) { return 1; } };
struct Q { int operator|(int) const { return 1; } };
void f(P p, Q q) {
    1 | p;        // error
    q | 1;
    (void)(1 | p);
    int kept = 1 | p;
    (void)kept;
}
