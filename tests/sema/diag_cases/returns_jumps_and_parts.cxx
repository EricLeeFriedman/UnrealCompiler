int g0() { return; }  // error
int* g1(bool b) { if (b) return nullptr; return; }  // error
void g2() { return {}; }  // error
struct A { A() { return (void)0; } };  // error
void h(int);
struct B { B() { return h(1); } };  // error
struct C { C() { return; } ~C() { return; } };
void g3() { return h(1); }
auto g4() { return; }
decltype(auto) g5() { return; }
auto g6() -> void { return; }
using V = void;
V g7() { return; }
void g8(int c, int* a) { switch (c) { case 0: for (int x : *(int(*)[2])a) { case 1:; } } }  // error
void g9(int c) { switch (c) { case 0: try { case 1:; } catch (int e) {} } }  // error
void g10(int c) { switch (c) { case 0: try {} catch (...) {} break; case 1:; } }
void g11(int c, int* a) { switch (c) { case 0: for (int x : *(int(*)[2])a) { switch (x) { case 1:; } } break; case 1:; } }
void g12(int c, const int k) { switch (c) { case k: break; } }  // error
void g13(int c) { const int k = 1; switch (c) { case k: break; } }

struct R { int& r; };
struct K { const int r; };
struct S1 { R n; S1() {} };  // error
struct S2 { K n; S2() {} };  // error
struct S3 : R { S3() {} };  // error
int q;
struct S4 { R n; S4() : n{q} {} };
struct S5 { R n{q}; S5() {} };
struct R2 { int& r = q; const int s = 1; };
struct S6 { R2 n; S6() {} };
struct S7 : R2 { R2 m[2]; S7() {} };
auto g14 = []() -> void { return {}; };  // (clang takes the empty list, in a lambda only)
auto g15 = []() -> void { return 1; };  // error
auto g16 = []() -> int { return; };  // error
# 40 "sys.h" 3
int s0() { return; }  /* a system header: nothing is said */
