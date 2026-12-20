// __PRETTY_FUNCTION__ of a function template whose parameters include unnamed ones: they are
// left out of the bracketed list, and the brackets too when none is named.
template <typename T, int> int Both() {
    static_assert(sizeof(__PRETTY_FUNCTION__) == sizeof("int Both() [T = int]"));
    return 0;
}
template <typename, int> int Neither() {
    static_assert(sizeof(__PRETTY_FUNCTION__) == sizeof("int Neither()"));
    return 0;
}
int use() { return Both<int, 1>() + Neither<char, 2>(); }
