// flags: -Wdeprecated-declarations -Werror
// A deprecated function whose address is taken, and a deprecated operator, are uses of it.
[[deprecated]] void f();
void g();
void g(int);
struct T {
    [[deprecated]] T operator-(int) const;
    T operator+(int) const;
    [[deprecated]] void operator()();
};
void h(T t) {
    void (*p)() = f; // error
    auto q = &f; // error
    f(); // error
    t - 1; // error
    t + 1;
    t(); // error
    void (*r)() = g;
}
