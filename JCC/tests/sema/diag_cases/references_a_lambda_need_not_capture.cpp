// A reference to a static member, or to what a constexpr pointer points at, is a constant: a lambda uses it without a capture.
struct S { int x; static int y; static constexpr int k = 2; };
int g[3];
S o;
void f(S* p, S v) {
    int& a = p->y;
    int& b = v.y;
    const int& c = v.k;
    constexpr int* q = g;
    int& d = *q;
    int& e = q[1];
    constexpr S* w = &o;
    int& h = w->x;
    auto l = [] { return a + b + c + d + e + h; };
    int& i = p->x;
    int& j = v.x;
    auto m = [] { return i; };  // error
    auto n = [] { return j; };  // error
    l(); m(); n();
}
