// Compiled with --check-sources (pch_test.py), with the prefix's image and without: the same mistakes are found.
// Some are found by what prefix.h declares: types it names, a function it defines, a name it has too.
IntReference* points_to_reference;
int Exported::missing() { return 1; }
inline int twice(int x) { return x + x; }
void change() {
    const int fixed = 1;
    fixed = 2;
}
static_assert(prefix_constant == 6);
int shadows(int prefix_static) {
    int unused = 3;
    return prefix_static;
}
// (A function that a class of the prefix declares virtual.)
struct Sized : Measured { long size() const; };
// No mistake: once the module is made, "second" is typed where the lambda in "both" calls it, and is not inside that one.
static void nothing() {}
struct Runner { template <class F> Runner(F f) { f(1); } };
struct Menu { template <class F> void bind(F&& f) { Runner runner(f); } };
void lambdas(bool all) {
    int numbers[3] = {1, 2, 3};
    Menu menu;
    auto both = [all, &menu](auto&& a, auto&& b) {
        if (all) { menu.bind([a, b](int) { Menu inner; inner.bind(a); inner.bind(b); }); } else { menu.bind(a); }
    };
    auto first = [numbers](int) { for (int number : numbers) { ++number; } };
    auto second = [numbers](int) { if (numbers[0] == 1) { nothing(); } };
    both(first, second);
}
