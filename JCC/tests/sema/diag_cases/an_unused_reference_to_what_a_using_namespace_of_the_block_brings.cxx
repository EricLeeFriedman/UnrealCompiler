// flags: -Wall -Wunused-value
// An unused reference is typed again for its warning, which sees the "using namespace" of its block too (not that of a lambda outside of functions).
struct A {};
struct B {};
int get(const A& a);
int& same(B& b);
namespace inner {
const B& get(const B& b);
B& get(B& b);
}
void by_const(B& b) {
    using namespace inner;
    const B& unused = get(b);  // error
}
void in_a_block(B& b) {
    using namespace inner;
    {
        B& unused = get(b);  // error
    }
}
auto in_a_lambda = [](const B& b) {
    using namespace inner;
    const B& unused = get(b);
};
void still_told(B& b) {
    int& unused = same(b);  // error
}
void still_wrong(B& b) {
    const int& unused = get(b);  // error
}
