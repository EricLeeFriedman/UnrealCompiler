// flags: -Wunreachable-code-aggressive -Wparentheses -Wself-assign -Wsizeof-pointer-div -Wsizeof-array-div -Wsizeof-array-argument -Wstring-compare -Wswitch-bool -Wself-move
typedef unsigned long long size_t;
void g();
bool a(bool x, bool y) { return !x == y; }
bool b(int x, int y) { return !(x == y) || (!x) == y; }
struct O { bool operator!(); bool operator==(int); }; bool c(O o) { return !o == 1; }
int d(int a, int b) { return (a & 2) | b | (a ^ b); }
struct F { F operator|(F) const; F operator&(F) const; }; F e(F a, F b) { return a & b | a; }
#define OR(a, b) a | b
int f(int a) { return OR(a & 1, 2); }
struct Os { Os& operator<<(int); }; void h(Os& s, int a) { s << a + 1; }
int i(int a) { return a << (a + 1); }
size_t k() { int x[4]; return sizeof(x) / sizeof(x[0]) + sizeof(x) / sizeof(int) + sizeof(x) / sizeof(*x); }
size_t m(int* p) { return sizeof(p) / sizeof(void*) + sizeof(int) / sizeof(*p); }
size_t n(int x[4]) { return sizeof(x[0]) + sizeof(*x); }
size_t o(int (&x)[4]) { return sizeof(x) / sizeof(int); }
struct Str { bool operator==(const char*) const; }; bool p(Str s) { return s == "x"; }
bool q(const char* s) { return s[0] == 'x' && s != nullptr; }
void r(int x) { switch (x == 1 ? 1 : 2) { default: break; } }
namespace std { template <class T> T&& move(T& t); }
struct S { int a; int b; void set(const S& o) { a = o.a; this->b = o.b; } };
void s(S& x, S& y) { x = std::move(y); }
int t(int x) { if (x) { return 1; } g(); return 0; }
void u(int x) { for (;;) { if (x) break; g(); } }
int w(int x) { switch (x) { case 1: return 1; case 2: { break; } default: return 3; } return 0; }
int y(int x) { do { if (x) continue; return 1; } while (x); return 0; }
int z(int x) { if (x) goto done; return 1; done: return 2; }
void aa(int x) { while (x) { return; } g(); }
#define LOG(x) do { if (x) {} } while (0)
void k1(int x) { return; LOG(x); }
void k2() { return; ; }
void k3() { return; static_assert(true); }
void k4() { return; __builtin_unreachable(); }
void k5() { do { return; } while (0); g(); }
void k6() { return; typedef int T; }
#define BRK break
void k7(int x) { switch (x) { case 1: return; BRK; default: break; } }

void negated_on_purpose(int x, int y, bool b) {
    if (!!x == y) y = 0;
    if (!b == x) y = 0;
    if (!(x > 1) == y) y = 0;
    if (!(b & b) == y) y = 0;
    if (!+b == y) y = 0;
}

void reached_by_a_label(int x) {
    if (x > 1) goto l;
    if (x) return; else return; { l: x = 0; }
}
void reached_in_a_block(int x) { if (x) goto l; return; { l: x = 0; } x = 1; }
void reached_in_a_loop(int x) { if (x) goto l; return; for (;;) { l: x = 0; } }
void reached_by_a_case(int x) {
    switch (x) {
    case 1: return;
        while (x) { case 2: x = 0; }
        x = 1;
    }
}
