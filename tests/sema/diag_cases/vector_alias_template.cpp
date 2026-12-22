// An alias template of a vector whose size is a template parameter, as libc++'s __simd_vector is, is a vector of that
// size, and a call that deduces from one is not an error.
typedef decltype(sizeof(0)) size_t;
template <class T, size_t N> using simd_vector __attribute__((__ext_vector_type__(N))) = T;
template <class T, size_t N> int lanes(simd_vector<T, N>) { return N; }
template <class T, size_t N> auto to_int(simd_vector<T, N> v) { return __builtin_convertvector(v, simd_vector<int, N>); }
template <class T>
int in_instance(T) {
    constexpr size_t n = 16 / sizeof(T);
    using vec = simd_vector<T, n>;
    vec l = {};
    vec r = {};
    auto c = to_int(l == r);
    return lanes(c);
}
typedef int v4 __attribute__((__ext_vector_type__(4)));
int use(v4 a, v4 b) { return lanes(a) + lanes(a == b) + in_instance(1); }
static_assert(sizeof(simd_vector<int, 4>) == 16, "");
