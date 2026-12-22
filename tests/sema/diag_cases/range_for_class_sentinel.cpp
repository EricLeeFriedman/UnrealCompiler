// A pointer iterator ended by a class, and decltype of an enumerator a template declares.
struct End {
    int* p;
};
bool operator!=(int* it, End e) { return it != e.p; }
struct Four {
    int values[4];
    int* begin() { return values; }
    End end() { return {values + 4}; }
};
int sum(Four& f) {
    int total = 0;
    for (int x : f) total += x;
    return total;
}
template <int N>
struct Holder {
    enum class Kind { A, B };
    enum Plain { C };
    void use();
};
template <int N>
void Holder<N>::use() {
    decltype(Kind::B) k = Kind::A;
    decltype(C) c = C;
    (void)k;
    (void)c;
}
void instantiate() {
    Holder<0> h = {};
    h.use();
}
