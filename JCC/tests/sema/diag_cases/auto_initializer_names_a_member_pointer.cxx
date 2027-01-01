// flags: -Wall
// What is named in the initializer of an "auto" variable is named there, not where the variable is used.
struct Point { int x; int y; };
template <class F> struct View { F f; const int* begin() const { return nullptr; } };
struct Pipe { template <class F> View<F> operator()(F f) const { return View<F>{f}; } };
constexpr Pipe transform{};
int f() {
    auto ys = transform(&Point::y);
    int n = 0;
    n += *ys.begin();
    return n;
}
