// flags: -Wstring-compare -Wunused-result -Wdeprecated-declarations -Wsizeof-array-div -Wsizeof-pointer-div -Wparentheses -Wself-assign -Wreturn-type -Wformat -Wbitfield-constant-conversion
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
