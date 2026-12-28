// Templates that take references to parameters at other places in their lists: neither is the more specialized, in clang.
template <class T, class U> int by_kind(T&&, U);
template <class U, class T> int by_kind(T&, U);
template <class T, class U> int told(T&&, U);
template <class T, class U> int told(T&, U);
void calls(const int n) {
    by_kind(n, 1);  // error
    told(n, 1);
}
