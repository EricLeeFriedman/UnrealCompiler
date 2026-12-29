// Invalid code whose type "auto" asks for itself: no crash. (clang refuses both; we say so of the first.)
void in_a_lambda() {
    auto f = [&] { return f; }; // error
}
struct A { int i; };
template <int>
void in_a_binding(int j) {
    auto [j] = A{j};
}
void use() { in_a_binding<0>(0); }
