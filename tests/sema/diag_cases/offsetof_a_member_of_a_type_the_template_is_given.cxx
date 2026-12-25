// "offsetof(T, member)" in a template: the member is looked up when T is known, its indexes are names where they stand.
template <class A, class B> struct Pair {};
template <class T> struct Holder {
    typedef typename T::inner Inner;
    int of_parameter() { return __builtin_offsetof(T, member); }
    int of_member() { return __builtin_offsetof(Inner, first.second); }
    int of_pair(int k) { return __builtin_offsetof(Pair<T, int>, items[k]); }
    int of_undeclared_index() { return __builtin_offsetof(T, items[undeclared]); }  // error
};
struct Empty {};
int none() { return __builtin_offsetof(Empty, member); }  // error
