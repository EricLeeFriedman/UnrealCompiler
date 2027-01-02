// A structured binding is not in its own initializer after the ")" of a range-based for or of a condition.
namespace cfg { struct O { int x; int arg; }; O options[] = {{1, 2}}; }
struct Pair { int a; int b; explicit operator bool() const { return a != 0; } };
Pair make();
void print() {
    int total = 0;
    for (const auto& [cmd, arg] : cfg::options) { int s = cmd; total = arg; }
    for (auto [cmd, arg] : cfg::options) total = cmd;
    if (auto [a, b] = make()) total = b;
}
void wrong() {
    auto [a] = a;  // error
}
