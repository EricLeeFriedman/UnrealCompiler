// Invalid code whose type "auto" asks for itself: no crash. (clang refuses both; we say nothing of them yet.)
void in_a_lambda() {
    auto f = [&] { return f; };
}
struct A { int i; };
template <int>
void in_a_binding(int j) {
    auto [j] = A{j};
}
void use() { in_a_binding<0>(0); }
