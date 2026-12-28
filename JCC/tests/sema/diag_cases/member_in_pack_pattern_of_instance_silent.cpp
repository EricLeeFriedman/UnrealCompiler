// A member that a class lacks, named in the pattern of a pack expansion or a fold over no elements:
// the pattern is never instantiated, so it is no error.
template <int N> struct Base { int a[N]; };
template <> struct Base<0> {};
template <int N> struct Holder : Base<N> {
    template <class... Is, int... Seq>
    int sum(Is... is) const {
        return static_cast<int>(((is * this->a[Seq]) + ... + 0));
    }
    template <class... Is>
    int count(Is... is) const { return (0 + ... + (is + this->a[0])); }
};
int use() {
    Holder<0> h = {};
    return h.sum<>() + h.count();
}
