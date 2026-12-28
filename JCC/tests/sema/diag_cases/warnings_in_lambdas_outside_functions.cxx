// flags: -Wempty-body -Wreturn-type -Wdivision-by-zero -Wparentheses
void g();
#define SAY() g()
auto g0 = [] { bool a = true; if (a); }; // error
auto g1 = [](int x) { if (x) return 1; }; // error
auto g2 = [](int x) -> int { if (x) return 1; }; // error
auto g3 = [](int x) { if (x) return 1; return 0; };
auto g4 = [](int x) { if (x) return; };
auto g5 = [](auto x) { if (x) return 1; };
struct S { static inline auto m = [](int y) { return y / 0; }; }; // error
namespace N { auto n = [](int x) { if (x = 1) g(); }; } // error

void loops(bool a) {
    for (int i = 0; i < 3; ++i); { g(); } // error
    while (a); // error
        g();
    for (;a;);
    g();
    for (;a;);
    SAY();
    while (a)
        ;
    { g(); }
    auto l = [&] {
        while (a); { g(); } // error
        if (a) while (a);
            g();
    };
    auto r = [&] { if (a) return 1; }; // error
}
