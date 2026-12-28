namespace ns { enum E { x }; using T = int; }
struct S { int a, b; };
S make();
struct Truth { Truth(int); explicit operator bool() const; };
static auto [sa, sb] = make();
struct C { static int n; int m; static const int k; };
int C::n = 0;
const int C::k = 1;
void valid() {
    if (int v = 1) {}
    if (Truth t{1}) {}
    while (int v{0}) {}
    for (using U = ns::T; U v = 0;) {}
    if (using U = ns::T; false) {}
    auto [a, b] = make();
    const auto& [c, d] = make();
}
void f0() { while (int v) ; } // error
void f1() { if (Truth t(1)) {} } // error
void f2() { for (using ns::x; true;) ; } // error
S s;
virtual auto [e, f] = s; // error
explicit auto [g, h] = s; // error
inline auto [i, j] = s; // error
struct Holds { auto [k, l] = make(); }; // error
static int C::n2 = 0; // error
int C::m = 0; // error
