// flags: -Wnull-dereference -Wunsequenced
// The walk for an instance's warnings types no call: "only_bytes(int)" is in a discarded branch, and typing it would make it.
template <class T> auto only_bytes(T v) {
    static_assert(sizeof(T) == 1, "bytes only");
    return v;
}
template <class T> void each(int (&a)[2]) {
    for (int x : a) {
        if constexpr (sizeof(T) == 1) only_bytes(T{});
    }
}
void use(int (&a)[2]) {
    each<int>(a);
    each<char>(a);
}
