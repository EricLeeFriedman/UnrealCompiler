// flags: --ir --check-sources
// Debug information describes the types a class names. That needs none of them whole, so their static_asserts are not asked.
template <int I>
struct Reason {
    static_assert(I != 8, "not this one");  // error
    static constexpr int get() { return I; }
};
template <int I>
struct Other {
    static_assert(I != 8, "not this one either");
    static constexpr int get() { return I; }
};
template <class P>
struct Attribute {
    using Predicate = P;
    typedef P* Pointer;
    int value;
};
int only_named() {
    Attribute<Other<8>> attribute = {};
    attribute.value = 2;
    return attribute.value;
}
int made() {
    Attribute<Reason<8>> attribute = {};
    attribute.value = 2;
    Reason<8> reason = {};
    return attribute.value + static_cast<int>(sizeof(reason));
}
