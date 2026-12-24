void* a() __attribute__((alloc_align(1))); // error
void* b(int) __attribute__((alloc_size(2))); // error
void c(const char*, ...) __attribute__((format(printf, 0, 2))); // error
void d(const char*, ...) __attribute__((format(printf, 1, 4))); // error
void e(int*) __attribute__((nonnull(2))); // error
void* f(int, int) __attribute__((alloc_size(1, 2)));
void g(const char*, ...) __attribute__((format(printf, 1, 2)));
struct H { void h(const char*, ...) __attribute__((format(printf, 2, 3))); };
// Where nothing that is a pointer comes back, the attribute is dropped with a warning.
void i() __attribute__((alloc_align(1)));
