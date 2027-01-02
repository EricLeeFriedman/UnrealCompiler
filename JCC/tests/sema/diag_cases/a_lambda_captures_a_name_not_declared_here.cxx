// A lambda captures local variables, all declared before it: a name that nothing visible declares is wrong, whatever else has that name.
namespace elsewhere { bool flag; }
template <class V> struct Op {
    void run() { auto a = [&, flag](int) {}; a(1); }  // error
    void run2() { auto a = [this, flag] {}; a(); }  // error
};
void plain() { int v = 0; auto a = [v, flag] {}; a(); }  // error
void valid(int p) {
    int l = 0;
    auto a = [l, p] { auto b = [l] {}; b(); };
    auto c = [v = 1] { auto d = [v] {}; d(); };
    a();
    c();
}
template <class... A> void packs(A... a) {
    auto f = [a...] {};
    auto g = [... b = a] { auto h = [b...] {}; h(); };
    f();
    g();
}
