// A parameter "const Spec<Conv<A>()>&" names A only in an expression: nothing is deduced from
// its argument (absl::StrFormat's FormatSpec), which is converted to Spec<1> once A is known
// from another argument.
template <class T> constexpr int Conv() { return 1; }
template <int C> struct Spec {
    Spec(const char *s) {}
};
template <class A> int fmt(const Spec<Conv<A>()> &f, const A &a) { return 1; }
template <class A> int swapped(const A &a, const Spec<Conv<A>()> &f) { return 2; }

int valid() {
    return fmt("%d", 1u) + swapped(1u, "%d") + fmt<unsigned>("%d", 1u);
}

int invalid() {
    return fmt(5, 1u);  // error
}
