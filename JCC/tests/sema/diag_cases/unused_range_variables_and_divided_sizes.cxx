// flags: -Wunused-variable -Wsizeof-array-div
struct A { int v; ~A(); };
struct T { int v; };
typedef int U __attribute__((unused));
struct M {} __attribute__((unused));
void ranges(int (&a)[4], A (&b)[2], T (&c)[2]) {
    for (auto& e : a) {} // error
    for (int e : a) {} // error
    for (auto& e : b) {} // error
    for (auto e : b) {}
    for (auto e : c) {} // error
    for (const auto& e : c) {} // error
    for ([[maybe_unused]] auto e : a) {}
    U u;
    M m;
    int n; // error
}
void sizes(int* p) {
    int a[10];
    char bytes[8];
    int x = sizeof a / sizeof p; // error
    int y = sizeof a / sizeof(short); // error
    int z = sizeof a / sizeof a[0] + sizeof a / sizeof *p + sizeof bytes / sizeof(int) + sizeof a / (sizeof(short));
    (void)x, (void)y, (void)z;
}
enum [[maybe_unused]] E1 { e1 };
enum E2 { e2 } __attribute__((unused));
using U2 [[maybe_unused]] = int;
namespace N { typedef int Q __attribute__((unused)); }
typedef int Q;
template <class T> struct Of {};
struct Held { ~Held(); };
struct Step { Held operator*(); Step& operator++(); bool operator!=(Step); };
struct Steps { Step begin(); Step end(); };
void marked(Steps steps) {
    E1 a;
    E2 b;
    U2 c;
    auto d = U(1);
    Q e; // error
    N::Q f;
    U* g; // error
    Of<U> h; // error
    for (const Held& x : steps) {}
    for (auto&& y : steps) {}
}
