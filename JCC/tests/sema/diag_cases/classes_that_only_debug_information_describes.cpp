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
// Nor what the members of a class are declared with, where only a pointer to the class is there.
template <int I>
struct Named {
    static_assert(I != 8, "not this one either");
    using type = int;
    static const int count = 1;
};
template <int I>
struct Pointee {
    typename Named<I>::type value;
    static const int count = Named<I>::count;
    typename Named<I>::type get();
};
Pointee<8>* pointer;
template <int I>
struct Holder {
    Pointee<I>* pointer;
    Pointee<I> get();
};
Holder<8> holder;
