// The condition of a static_assert is read like any expression: its errors are found.
void take(int*);
constexpr int one() { return 1; }
static_assert(one() == 1);
static_assert(sizeof(take(nullptr), 0) > 0);
static_assert((take(1), true)); // error
struct S {
    static_assert((take(2.5), true)); // error
};
void f() {
    static_assert((take(3), true)); // error
    static_assert(one() == 1, "fine");
}
