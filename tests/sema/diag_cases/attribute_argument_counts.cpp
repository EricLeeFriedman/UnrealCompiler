void a() __attribute__((noinline(1))); // error
void b() __attribute__((format(printf, 1))); // error
void c() __attribute__((constructor(1, 2))); // error
void d() __attribute__((deprecated("a", "b", "c"))); // error
[[deprecated("a", "b")]] void e(); // error
// GNU's own deprecated takes a message and a replacement.
void f() __attribute__((deprecated("message", "replacement")));
void g(const char*, ...) __attribute__((format(printf, 1, 2), cold(), noinline));
