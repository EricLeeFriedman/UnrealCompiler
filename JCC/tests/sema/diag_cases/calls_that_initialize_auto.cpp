// What is wrong in a call is said where its result initializes "auto" too.
struct I {};
int g(int);
struct M {
    int t(int);
};
void f(I i, M& m) {
    auto a = g(i);  // error
    auto b = g((int)i);  // error
    auto c = m.t(i);  // error
    auto d = g(1, 2);  // error
    auto e = g(1);
}
