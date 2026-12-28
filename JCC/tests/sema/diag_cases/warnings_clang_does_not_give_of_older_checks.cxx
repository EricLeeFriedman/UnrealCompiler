// flags: -Wstring-compare -Wunused-result -Wdeprecated-declarations -Wsizeof-array-div -Wsizeof-pointer-div -Wparentheses -Wself-assign -Wreturn-type -Wformat -Wbitfield-constant-conversion -Wnull-dereference -Wunsequenced -Wcall-to-pure-virtual-from-ctor-dtor -Wxor-used-as-pow -Wstring-plus-int -Wsizeof-pointer-memaccess
extern "C" int printf(const char*, ...);
bool s1(const char* p) { return "foo" == (const char*)0 || nullptr != "foo" || (static_cast<const char*>(0)) == "foo"; }
bool s2(const char* p) { return "foo" == p; } // error
[[nodiscard]] int must();
int other();
void c1(bool k) { (k ? must : other)(); }
void c2() { must(); } // error
struct __attribute__((deprecated)) Old { void m() __attribute__((deprecated)); int k(Old* p); };
int Old::k(Old* p) { p->m(); (*p).m(); return 0; }
struct U { void f() __attribute__((deprecated)); void g(); };
void U::f() { g(); f(); }
void U::g() { f(); } // error
struct V {} __attribute__((deprecated));
int arr[10]; unsigned buf[40];
unsigned d1() { return sizeof(arr) / sizeof(decltype(arr[0])) + sizeof(buf) / (sizeof(unsigned char)); }
unsigned d2() { return sizeof(arr) / sizeof(short); } // error
void e1(int a, int b, int d) {
  if (a)
    if (b) d++;
    else // error
      d--;
}
#define LHS v
void sa(int v) { LHS = v; v = LHS; volatile int w = 0; volatile int& r = w; w = w; r = r; }
void sb(int v) { v = v; } // error
[[noreturn]] int n1() { for (;;) {} }
[[gnu::naked]] int n2(int x) { }
__attribute__((cpu_dispatch(ivybridge, atom))) int n3() {}
int n4() { } // error
struct X { unsigned long long a : 1; long long c : 32; unsigned long long e : 33; int i : 2; int j : 2; } x, y;
void p1(bool k) { printf("%d %d", x.a, x.c); (k ? x.i : y.j) = 3; }
void p2() { printf("%d", x.e); } // error
void p3() { x.i = 3; } // error
void z1() { if (*(int*)0) {} } // error
int z2() { return *(int*)0; } // error
int* z3() { return &*(int*)0; }
void z4() { int i = 0; int x = (i = 1) + i; } // error
void z5() { int i = 0; int x = (i = 1) + 2; i = x; }
struct B1 { virtual void f() = 0; };
struct B2 : B1 { B2() { f(); } }; // error
struct B3 : B1 { void f() override; B3() { f(); } };
int z6() { return 10 ^ -6; } // error
int z7() { return 2 ^ -3; }
enum E { kE };
const char* operator+(const char*, E);
const char* z8() { return "foo" + kE; }
const char* z9() { return "foo" + 1; } // error
namespace ns { void memset(void*, char, int); void f(int* i) { memset(i, 0, sizeof(i)); } }
struct Bits { long a : 2; unsigned long b : 32; long long c : 3; long d; } bits;
void b1() { printf("%d", bits.a); printf("%u", bits.b); printf("%d", bits.c); }
void b4() { printf("%ld", bits.a); } // error
void b5() { printf("%lu", bits.b); } // error
void b6() { printf("%lld", bits.c); } // error
void b2() { printf("%lld", bits.a); } // error
void b3() { printf("%d", bits.d); } // error
