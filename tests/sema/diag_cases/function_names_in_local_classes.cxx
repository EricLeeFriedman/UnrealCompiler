// "__FUNCTION__" in a class that is in a function names that function; outside of functions it is empty.
template <class T, unsigned long long N>
constexpr bool equal(const T (&a)[N], const T (&b)[N]) {
    for (unsigned long long i = 0; i < N; i++)
        if (a[i] != b[i]) return false;
    return true;
}
void in_local_class() {
    struct {
        char name[sizeof(__FUNCTION__)];
    } constexpr s = {__FUNCTION__};
    static_assert(equal(__FUNCTION__, s.name));
}
static_assert(equal(__FUNCTION__, ""));
static_assert(equal(__FUNCTION__, "a"));  // error
