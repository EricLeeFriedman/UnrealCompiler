// "g<int>" with a parameter still to deduce: the type of what it is given to says it, the result here ([over.over]).
template <class R, class T> R g(T) { return R(4); }
template <class T> int g(T*) noexcept { return 6; }
int (*b)(long) = g<int>;
int a1() { int (*p)(long) = &g<int>; return p(1); }
int a2() { int (*p)(long); p = g<int>; return p(1); }
int a3() { return static_cast<int (*)(long)>(g<int>)(1); }
int one(int (*p)(long)) { return p(1); }
int a5() { return one(g<int>) + one(&g<int>); }
auto a6() -> int (*)(long) { return g<int>; }
struct Ag { int (*p)(long); };
int a7() { Ag l = {g<int>}; int (*p[])(long) = {g<int>, &g<int>}; int (&r)(long) = g<int>; return l.p(1) + p[0](1) + r(1); }
int two(int (*p)(long) = g<int>) { return p(1); }
int c1() { int (*p)(long, long) = g<int>; return p(1, 2); }  // error
