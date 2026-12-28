struct F {
    int operator()(int, int&&);
};
template <class G>
concept takes_lvalue = requires(G g, int& i) { g(1, i); };
template <class G>
concept takes_rvalue = requires(G g, int i) { g(1, static_cast<int&&>(i)); };
template <class G>
    requires takes_lvalue<G>
int lvalue(G) { return 1; }
template <class G>
    requires takes_rvalue<G>
int rvalue(G) { return 1; }
int f() {
    rvalue(F{});
    return lvalue(F{});  // error
}
