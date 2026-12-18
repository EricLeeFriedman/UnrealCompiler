// A unary or binary operator whose best function is declared "= delete" is an error.
struct P {
    bool operator~() = delete;
    bool operator==(const P&) = delete;
    bool operator<(const P&) const { return true; }
};
struct Q { bool operator==(const Q&) const { return true; } };
void f(P a, Q q) {
    if (a < a) {}
    if (q == q) {}
    if (~a) {}      // error
    if (a == a) {}  // error
}
