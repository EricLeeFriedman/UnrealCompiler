// flags: -Werror -Wdangling -Wreturn-stack-address
// What a braced list gives the members of an aggregate that is gone before they are, and what lives long enough.
struct S { ~S(); int x; int* p() [[clang::lifetimebound]]; };
S ms(); int mki(); extern int g;
struct V { V(); V(const S& s [[clang::lifetimebound]]); };
struct A { const int* p; int n; };
struct R { const int& r; };
struct N { A a; V v; };
A a1() { int l = 0; return {&l, 1}; }  // error
A a2() { int l[2]; return {l}; }  // error
R a3() { int l = 0; return {l}; }  // error
R a4() { return {mki()}; }  // error
A a5() { return {&g, 1}; }
A a6() { static int k; return A{&k, 2}; }
N a7() { int l; return {{&l, 0}, V()}; }  // error
V a8() { S s; return {s}; }  // error
void f() {
    A b{ms().p(), 0};  // error
    A c = {ms().p()};  // error
    N d{{ms().p(), 0}, ms()};  // error
    R e{mki()};
    int l = 0;
    A h{&l, l};
}
A a9() { int l = 0; return {nullptr, l}; }
A a10(int* q) { return {q, *q}; }
