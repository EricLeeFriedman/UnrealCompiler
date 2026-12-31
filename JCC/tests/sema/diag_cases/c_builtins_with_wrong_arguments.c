int i; unsigned u; float f; int *p; const int *cp; char c; _Bool b;

void fine(void) {
    __builtin_prefetch(0);
    __builtin_prefetch(p, 0, 3);
    __builtin_return_address(0);
    __builtin_frame_address(1);
    __builtin_alloca_with_align(u, 8);
    __builtin_assume_aligned(p, 16);
    __builtin_assume_aligned(p, 4294967296, i);
    __builtin_object_size(p, 1);
    __builtin_isnan(f);
    __builtin_signbit(1.0);
    __builtin_isgreater(i, f);
    __builtin_fpclassify(0, 1, i, i, 3, f);
    __builtin_fminf(i, f);
    __builtin_add_overflow(b, c, &i);
    __builtin_popcountg(u);
    __builtin_popcountg((unsigned char)0);
    __builtin_clzg(u, c);
}

void wrong(const char *s, ...) {
    __builtin_prefetch(i);              // error
    __builtin_prefetch(p, 2);           // error
    __builtin_prefetch(p, 0, i);        // error
    __builtin_return_address(-1);       // error
    __builtin_frame_address();          // error
    __builtin_alloca_with_align(u, 4);  // error
    __builtin_assume_aligned(i, 16);    // error
    __builtin_assume_aligned(p, 31);    // error
    __builtin_object_size(p, 4);        // error
    __builtin_isnan(i);                 // error
    __builtin_isfinite(f, f);           // error
    __builtin_isgreater(i, i);          // error
    __builtin_fminf(p, f);              // error
    __builtin_add_overflow(p, 1, &i);   // error
    __builtin_add_overflow(1, 1, &cp);  // error
    __builtin_add_overflow(1, 1, cp);   // error
    __builtin_popcountg(i);             // error
    __builtin_clzg(u, u);               // error
}

void not_variadic(__builtin_va_list ap, int last) {
    __builtin_va_start(ap, last);       // error
}

void variadic(int last, ...) {
    __builtin_va_list ap;
    __builtin_va_start(ap, last);
    __builtin_va_start(ap);             // error
}
