// flags: -Winfinite-recursion -Wreturn-stack-address -Wsizeof-pointer-memaccess -Wdynamic-class-memaccess -Wself-assign -Wmismatched-new-delete -Wrange-loop-construct -Woverloaded-virtual -Wdivision-by-zero -Wshift-count-overflow -Wstring-plus-int -Wempty-body -Wreturn-type
typedef __SIZE_TYPE__ size_t;
extern "C" void* memset(void*, int, size_t);
extern "C" void* memcpy(void*, const void*, size_t);
extern "C" void* malloc(size_t);
extern "C" void free(void*);
int rec(int x) { return rec(x) + 1; }  // error
int* rs() { int x = 0; return &x; }  // error
int& rr() { int x = 0; return x; }  // error
struct S { int a, b; };
void sz(S* p) { memset(p, 0, sizeof(p)); }  // error
struct V { virtual void f(); int a; };
void dm(V* v) { memset(v, 0, sizeof(*v)); }  // error
void sa(int x) { x = x; }  // error
void mm() { int* p = new int[3]; delete p; }  // error
struct Big { Big(const Big&); Big(); };
struct R { Big* begin(); Big* end(); };
void rl(R r) { for (const Big& b : r) {} for (const auto b : r) {} }  // error
struct B { virtual void g(int); };
struct D : B { virtual void g(float); };  // error
int dz(int x) { return x / 0; }  // error
int sh(int x) { return x << 40; }  // error
const char* sp(int x) { return "abc" + x; }  // error
void eb(int x) { if (x); }  // error
void lam() { auto l = [](int x) -> int { if (x) return 1; }; l(1); }  // error
int cb() { try { return 1; } catch (...) {} }  // error
enum E { kE = 2 };
const char* p1() { return "abc" + 1; }  // error
const char* p2() { return "abc" + 3; }  // error
const char* p3(char c) { return c + "abc"; }  // error
const char* p8() { return "" + 0; }  // error
const char* p7() { return "abc" + kE; }  // error
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wself-assign"
void quiet(int x) { x = x; }
#pragma clang diagnostic pop
void loud(int x) { x = x; }  // error
void one_line(int x) { if (x) ; }  // error
void commented(int x) { if (x) /* why */ ; }  // error
struct Holds { int y[3]; int* q; };
int* member_of_a_value(Holds p) { return p.y; }  // error
int&& moved_local() { int local = 0; return static_cast<int&&>(local); }  // error
auto deduced_address() { int x = 0; return &x; }  // error
int by_a_constant_zero(int x) { const int z = 0; return x / z; }  // error
void bracketed_new() { int* p = (new int[3]); delete p; }  // error
