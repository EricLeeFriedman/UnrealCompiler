// The main file of the precompiled-header test (pch_test.py): it completes a class the
// prefix declares, and uses what the prefix defines.
struct Forward {
    char c;
    long long a;
};
int use(const Exported& e, Box<int> b, Forward f) { return e.get() + b.take() + twice(static_cast<int>(f.a)); }
MAKE_ADDER(add_three, 3)
int use_macros(int x) {
    int sum = add_one(x);
    ADD_TWICE(sum, x);
    sum += add_two(x);
    ADD_TWICE(sum, 4);
    return add_three(sum);
}
