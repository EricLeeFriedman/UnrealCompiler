// flags: -Winfinite-recursion -Wreturn-stack-address -Wsizeof-pointer-memaccess -Wdynamic-class-memaccess -Wself-assign -Wmismatched-new-delete -Wrange-loop-construct -Woverloaded-virtual -Wdivision-by-zero -Wshift-count-overflow -Wstring-plus-int -Wempty-body -Wreturn-type
typedef __SIZE_TYPE__ size_t;
extern "C" void* memset(void*, int, size_t);
extern "C" void* memcpy(void*, const void*, size_t);
extern "C" void* memmove(void*, const void*, size_t);
extern "C" int memcmp(const void*, const void*, size_t);
[[noreturn]] void die();
struct S { int a, b; };
struct V { virtual void f(); int a; };
struct P { int n; };
// recursion
int r1(int x) { if (x) return 0; return r1(x - 1); }
int r2(int x) { return x ? r2(x - 1) : 0; }
void r3(int x) { while (x--) r3(x); }
void r4(int x) { die(); r4(x); }
void r5(int x) { if (!x) return; r5(x - 1); }
int r6(int x) { return x && r6(x - 1); }
struct T { T* next; void walk() { next->walk(); } void w2(); };
void r7(int x) { switch (x) { case 0: return; } r7(x - 1); }
void r8(double x); void r8(int x) { r8(1.0); }
void r9() { auto l = [] { r9(); }; }
void r10(int x) { for (;;) { if (x) break; } r10(x); }
template <class Q> void r11(Q q) { r11(q); }
// returned addresses
int* a1() { static int x; return &x; }
int& a2() { static int x; return x; }
int* a3(int* p) { return p; }
int& a4(int* p) { return *p; }
int* a5(S* s) { return &s->a; }
int& a6(int& r) { return r; }
int* a7() { extern int g; return &g; }
S g_s; int* a8() { S& s = g_s; return &s.a; }
int* a9(int* p) { return &p[1]; }
int a10() { int x = 1; return x; }
const char* a11() { return "abc"; }
int* a12() { static int arr[3]; return arr; }
int& a13(int (&arr)[3]) { return arr[1]; }
int* a14() { int* p = nullptr; return p; }
S a15() { S s = {}; return s; }
// sizeof pointer
void m1(S* p) { memset(p, 0, sizeof(*p)); }
void m2(S* p) { memset(p, 0, sizeof(S)); }
void m3(S** pp) { memset(pp, 0, sizeof(S*)*4); }
void m4(S* p) { memset(&p, 0, sizeof(p)); }
void m5() { S a[4]; memset(a, 0, sizeof(a)); }
void m6(char* d, const char* s) { memcpy(d, s, sizeof(void*)); }
void m7(void* d, const S* s) { memcpy(d, &s, sizeof(s)); }
void m8(S** d, S* const* s, int n) { memcpy(d, s, n * sizeof(S*)); }
void m9(void* d, void* s) { memmove(d, s, sizeof(S)); }
void m10(S* p, S* q) { memcmp(p, q, sizeof(S)); }
void m11(char* d, S* q) { memcpy(d, &q, sizeof q); }
void m12(char* at) { char* next; memmove(&next, at, sizeof(char*)); }
void m13(char* d, int* s) { memcpy(d, s, sizeof(char*)); }
void m14(void* d) { memset(d, 0, sizeof(d)); }
void m15(void** d) { memset(d, 0, sizeof(void**)); }
// dynamic class
void d1(V* v) { memset((void*)v, 0, sizeof(V)); }
void d2(V** v) { memset(v, 0, sizeof(V*)); }
void d3(P* p) { memset(p, 0, sizeof(P)); }
void d4(V* v) { memset(static_cast<void*>(v), 0, sizeof(V)); }
void d5(void* d, V* v) { memcpy(d, &v->a, sizeof(int)); }
void d6(V* v) { memset(&v->a, 0, sizeof(v->a)); }
void d7(char* d, V** v) { memcpy(d, v, sizeof(*v)); }
// self assign
struct M { int x; void set(int x) { this->x = x; } };
void s2(int x, int y) { x = y; }
void s3(M a, M b) { a.x = b.x; }
void s4(int x) { x = x + 0; }
void s5(int* p) { *p = *p; }
void s6(int x) { x += x; }
#define SELF(a) a = a
void s7(int x) { SELF(x); }
void s8(int x) { (void)(x == x + 1); }
// new and delete
void n1() { int* p = new int[3]; delete[] p; }
void n2() { int* p = new int; delete p; }
void n3(int* p) { delete p; }
void n4(int c) { int* p = c ? new int : nullptr; delete p; }
void n6() { int* p = new int(3); delete p; }
void n7() { int* p = new int[2]{1, 2}; delete[] p; }
void n8() { P* p = new P{}; delete p; }
void n9() { P* p = new P(); delete p; }
void n10() { P* p = new P{1}; delete p; }
// arithmetic
int z1(int x) { return x / 1; }
int z2(int x) { return sizeof(x / 0); }
int z3(int x) { return x ? 0 : 1 / 2; }
double z4(double x) { return x / 0; }
int z5(int x) { if (false) return x / 0; return x; }
int z6(int x) { return 0 / (x | 1); }
int h1(int x) { return x << 31; }
long long h2(long long x) { return x << 40; }
unsigned long long h3(unsigned long long x) { return x >> 63; }
struct Str { Str& operator<<(int); }; void h4(Str s) { s << 40; }
int h5(char c) { return c << 8; }
int h6(short c) { return c << 20; }
const char* p4(const char* s) { return s + 1; }
const char* p5(int x) { return &"abc"[x]; }
char p6(int x) { return "abc"[x]; }
// empty bodies
#define NOTHING
void e1(int x) { if (x) NOTHING; }
void e2(int x) { if (x)
    ; }
void e4(int x) { while (x--); }
void e5(int x) { for (; x; --x); }
#define DO_NOTHING(x) ;
void e6(int x) { if (x) DO_NOTHING(x) }
void e7(int x) { if (x) {} }
#define IF_(x) if (x);
void e8(int x) { IF_(x) }
void e9(int x) { switch (x) {} }
void e10(int x) { if (x) x = 0; else {} }
// range loops
struct Big { Big(const Big&); Big(); };
struct Tr { int a[100]; };
struct R { Big* begin(); Big* end(); };
struct By { Big operator*(); void operator++(); bool operator!=(By); };
struct RB { By begin(); By end(); };
struct RT { Tr* begin(); Tr* end(); };
struct RI { int* begin(); int* end(); };
void l1(R r) { for (const Big& b : r) {} }
void l2(R r) { for (auto b : r) {} }
void l3(RB r) { for (const auto b : r) {} }
void l4(RI r) { for (const int b : r) {} }
void l5(R r) { for (const auto& b : r) {} }
void l6(R r) { for (auto&& b : r) {} }
void l7(RT r) { for (const Tr& b : r) {} }
struct D2 : Big { }; struct RD { D2* begin(); D2* end(); };
void l8(RD r) { for (const Big b : r) {} }
void l9(Big* (&r)[3]) { for (const auto b : r) {} }
void l10(int (&r)[3]) { for (const auto b : r) {} }
// hidden virtual
struct B { virtual void g(int); virtual void h(); void n(int); };
struct D1 : B { void g(int) override; void g(float); };
struct D3 : B { using B::g; void g(float); };
struct D4 : B { void n(float); };
struct D5 : B { static void k(); void g(int); };
struct D6 : D1 { void h(); };
struct B7 { virtual void g(int); virtual void g(float); };
struct D7 : B7 { void g(int); void g(float); };
struct D8 : B { D8(); ~D8(); void operator=(int); };
struct D9 : B { template <class Q> void g(Q); };
struct D10 : B { void g(int) const; void g(int); };
// lambdas and catch
int k1() { try { return 1; } catch (...) { return 2; } }
int k2() { try { die(); } catch (...) { return 2; } }
int k3() { try { return 1; } catch (...) { throw; } }
void k4() { try { } catch (...) {} }
void k5() { auto l = [](int x) -> void { if (x) return; }; }
void k6() { auto l = [](int x) -> int { if (x) return 1; return 2; }; }
void k7() { auto l = [](int x) -> int { die(); }; }
void k8() { auto l = [](int x) -> int { while (true) {} }; }
void k9() { auto l = [](int x) { if (x) return; }; }
void k10() { auto l = [](int x) -> int { switch (x) { default: return 1; } }; }
struct O1 { virtual void d(int*); virtual void d(long*); };
struct O2 : O1 { void d(int*) override; };
struct O3 { virtual void g(int); virtual void g(long); };
struct O4 : O3 { void g(int) override; void g(float);  };  // error
void g1(int x) { if (x) {}
  else;
}
void g2(int x) { if (x) x = 1; else; }
void g3(int x) { if (x) ; else x = 1; }
void g4(int x) { if (x) NOTHING ; }
struct Keeps { int y[3]; int* q; };
int* member_of_a_reference(Keeps& p) { return p.y; }
int* pointer_of_a_value(Keeps p) { return p.q; }
int&& moved_parameter(int& r) { return static_cast<int&&>(r); }
int copied(int x) { return static_cast<int&&>(x); }
auto deduced_value() { int x = 0; return x; }
auto deduced_static() { static int x; return &x; }
int by_a_constant_one(int x) { const int z = 1; return x / z; }
int behind_its_own_test(int x) { const int z = 0; return z ? x / z : 0; }
int dead_after_a_return(int x) { const int z = 0; if (sizeof(int) == 4) return x; return x / z; }
void bracketed_pair() { int* p = (new int[3]); delete[] p; }

// A reference to what a handle's conversion function gives, not to the handle.
struct Held { int v; };
struct Handle { Held* p; operator Held&() const { return *p; } operator const int&() const { return p->v; } };
Held& held(Handle h) { return h; }
const Held& held_const(Handle h) { return h; }
const Held& held_cast(Handle h) { return static_cast<const Held&>(h); }
const int& number(Handle h) { return h; }
