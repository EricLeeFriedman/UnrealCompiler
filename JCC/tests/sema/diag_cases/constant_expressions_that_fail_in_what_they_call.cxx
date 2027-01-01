// What no constant expression does, one or two calls deep: a static_assert of it is an error, and so are a constant and a consteval call.
int runtime(int v) { return v; }
constexpr int divided(int a) { return 1 / a; }
constexpr unsigned shifted(unsigned a) { return 1u << a; }
template <class T> constexpr T top(T t) { return T{1} << (t + sizeof(T) * 8 - 1); }
template <class T> constexpr bool past(T t) { return top<T>(t) == 0; }
constexpr int element(int a) {
    int x[3] = {1, 2, 3};
    return x[a];
}
constexpr int through(const int* p, int i) { return p[i]; }
constexpr int of_array(int a) {
    int x[3] = {1, 2, 3};
    return through(x, a);
}
constexpr int moved(int a) {
    int x[3] = {};
    int* p = x + a;
    return static_cast<int>(p - x);
}
constexpr int back(int a) {
    int x[3] = {};
    int* p = x + 1;
    p = p - a;
    return *p;
}
constexpr char letter(const char* p, int i) { return p[i]; }
constexpr int reached(int a) {
    if (a > 3) __builtin_unreachable();
    return a;
}
constexpr int trapped(int a) {
    if (a > 3) __builtin_trap();
    return a;
}
constexpr int read_end(int a) {
    int x[2] = {1, 2};
    int* p = x + a;
    return *p;
}
void f() {
    auto p = runtime(1);
    const auto q = 1;
    static_assert(p == 1);  // error
    static_assert(q == 1);
    static_assert(divided(1) == 1);
    static_assert(divided(0) == 1);  // error
    static_assert(shifted(31) != 0);
    static_assert(shifted(32) == 0);  // error
    static_assert(!past(0u));
    static_assert(past(1u));  // error
    static_assert(past(1ull));  // error
    static_assert(element(2) == 3);
    static_assert(element(3) == 3);  // error
    static_assert(element(-1) == 3);  // error
    static_assert(of_array(2) == 3);
    static_assert(of_array(3) == 3);  // error
    static_assert(moved(3) == 3);
    static_assert(moved(4) == 4);  // error
    static_assert(back(1) == 0);
    static_assert(back(2) == 0);  // error
    static_assert(letter("abc", 3) == 0);
    static_assert(reached(3) == 3);
    static_assert(reached(4) == 4);  // error
    static_assert(trapped(3) == 3);
    static_assert(trapped(4) == 4);  // error
    static_assert(read_end(1) == 2);
    static_assert(read_end(2) == 2);  // error
}
constexpr bool c1 = past(1u);  // error
constexpr int c2 = of_array(3);  // error
constexpr int c3 = reached(4);  // error
constexpr int c4 = reached(2);
// The rest of an array that a shorter string begins is zero.
int after_strings() {
    static constexpr char narrow[4] = "a";
    constexpr wchar_t wide[4] = L"a";
    constexpr const char* last = narrow + 3;
    static_assert(narrow[3] == 0 && wide[3] == 0 && *(wide + 3) == 0 && *last == 0);
    return 0;
}
