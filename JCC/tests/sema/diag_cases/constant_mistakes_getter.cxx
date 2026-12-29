// A constant asked of a member of an object that is not constant, through a function that gives it.
struct Box {
    int size_;
    constexpr int size() const { return size_; }
    constexpr int two() const { return 2; }
};
Box plain{1};
constexpr Box fixed{1};
const Box only_const{1};
static_assert(plain.size() == 1); // error
static_assert(only_const.size() == 1); // error
static_assert(fixed.size() == 1);
static_assert(plain.two() == 2);
void runtime(Box b) {
    static_assert(b.size() == 1); // error
    static_assert(b.two() == 2);
    int n = b.size() + plain.size();
}
constexpr int inside() {
    Box local{3};
    return local.size();
}
static_assert(inside() == 3);
