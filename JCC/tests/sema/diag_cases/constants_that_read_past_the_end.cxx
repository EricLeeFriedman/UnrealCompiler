// Constants whose value takes an element past the end of an array, a null pointer's object, or the result of a function that
// ends without one.
typedef int (*F)(int);
constexpr int id(int a) { return a; }
constexpr int two(int a) {
    if (a > 1) throw 1;
    return 2 * a;
}
constexpr int a5 = K(1).at(2);  // error
constexpr int a6 = K(1).at(-1);  // error
constexpr int a7 = K(1).at(1);  // error
constexpr int loc(int i) {
    int q[3] = {1, 2, 3};
    return q[i];
}
constexpr int a8 = loc(3);  // error
constexpr int a9 = loc(2);
constexpr int g[3] = {1, 2, 3};
constexpr int rd(int i) { return g[i]; }
constexpr int b1 = rd(3);  // error
constexpr int b2 = rd(1);
constexpr int nul(const int* p) { return *p; }
constexpr int b5 = nul(nullptr);  // error
constexpr int noret(int a) {
    if (a) return 1;
}
constexpr int b6 = noret(0);  // error
constexpr int two2(int i) {
    int m[2][2] = {1, 2, 3, 4};
    return m[0][i];
}
constexpr int b8 = two2(2);  // error
constexpr int nn(const int* p) { return p[0]; }
constexpr int c5 = nn(nullptr);  // error
struct P0 {
    int v;
    constexpr int get() const { return v; }
};
