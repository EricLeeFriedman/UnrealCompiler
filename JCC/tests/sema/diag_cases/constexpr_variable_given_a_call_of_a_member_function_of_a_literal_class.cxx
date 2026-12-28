// A constexpr member function, and a constexpr constructor, called in a constexpr variable are fine.
struct Lit { int v; constexpr Lit(int a) : v(a) {} constexpr int get() const { return v; } int plain() const { return v; } };
constexpr Lit lit(5);
constexpr int fine1 = lit.get();
constexpr int fine2 = Lit(6).get();
constexpr bool fine3 = __is_class(Lit);
constexpr int bad1 = lit.plain();  // error
