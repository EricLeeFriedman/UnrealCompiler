// What a lambda holds is not const in its result type, as clang has it.
int f(int&);
long f(const int&);
void g(int y) {
    auto a = [z = y + 1L]() -> decltype(z) { return z; };
    static_assert(__is_same(decltype(a()), long));
    auto b = [z = y]() -> decltype((z)) { throw z; };
    static_assert(__is_same(decltype(b()), int&));
    auto c = [y]() -> decltype((y)) { throw y; };
    static_assert(__is_same(decltype(c()), int&));
    auto d = [z = y](auto q) -> decltype(f(z) + q) { return q; };
    static_assert(__is_same(decltype(d(1)), int));
}
