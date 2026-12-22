// A member function with an explicit object parameter, "this Self&& self", takes the object it is
// called on as that argument: calls of it are not no-match errors.
struct V {
    template <class Self, class F> constexpr decltype(auto) visit(this Self&&, F&& f) { return f(1); }
    template <class R, class Self, class F> constexpr R visit(this Self&&, F&& f) { return f(1); }
    template <class Self> void each(this Self&&, int) {}
};
void g() {
    V v = {};
    v.visit([](auto) {});
    v.visit<void>([](auto) {});
    v.each(1);
}
