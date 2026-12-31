struct P { int* p; operator int*() const { return p; } };
struct D { operator double() const { return 1; } };
struct Plain {};

double fine(P p, D d, double x, void* v, int* q) {
    __builtin_prefetch(p);
    __builtin_memset_inline(v, d, 4);
    q = static_cast<int*>(__builtin_assume_aligned(q, 16, d));
    __builtin_alloca_with_align(x, 64);
    return __builtin_fmin(d, 2.0) + __builtin_fabs(d) + __builtin_expect_with_probability(x, 1, 0.5) + __builtin_object_size(p, 0);
}

void wrong(Plain a, int i) {
    __builtin_prefetch(a);      // error
    __builtin_prefetch(i);      // error
    __builtin_fmin(a, 1);       // error
}
