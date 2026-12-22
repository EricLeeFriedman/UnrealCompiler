// A conversion function declared "&&" is no candidate for an lvalue: the template that takes the lvalue is called.
struct It {};
struct Key {
    int k;
    operator It() &&; // plain-data-ok: the case is about conversion functions
};
struct Map {
    It erase(It);
    template <class K> requires(!__is_convertible(K&&, It)) unsigned long erase(K&&);
};
void lvalue_key(Map& m, Key& key) {
    auto n = m.erase(key);
    bool b = n == 1;
    (void)b;
}
