// A constexpr variable given what is certainly no constant ([expr.const]): a pointer out of its array, the distance of two arrays, what an
// element of a variable holds, an argument no one knows, the address of a variable of the function. And, after them, valid ones.
namespace arrays {
int buf[4]; int grid[2][3];
constexpr int* f(int i) { return buf + i; }
constexpr int* a = buf + 5;        // error
constexpr int* b = buf - 1;        // error
constexpr int* c = &buf[5];        // error
constexpr int* d = &grid[0][4];    // error
constexpr int* e = f(9);           // error
constexpr int v = buf[1];          // error
constexpr long long dd = buf - &grid[0][0]; // error
constexpr int* ok1 = buf + 4;
constexpr int* ok2 = &buf[4];
constexpr int* ok3 = &grid[0][3];
constexpr int* ok4 = &grid[1][0];
constexpr long long ok5 = &buf[3] - buf;
extern int un[];
constexpr int* ok7 = f(4);
void g(int n) {
    constexpr int* p = f(n);       // error
    int l[2];
    constexpr int* q = l;          // error
    static int sl[2];
    constexpr int* r = sl;
    constexpr int s = n;           // error
    constexpr int* t = &n;         // error
    constexpr bool u = sizeof(n) == 4;
    constexpr int w = sizeof l;
}
}  // namespace arrays
namespace reads {
int b1[4]; constexpr int* a0 = &b1[-1]; // error
constexpr const int* a1 = &(&b1[1])[4]; // error
constexpr int* a2 = 5 + b1; // error
constexpr int* a3{&b1[7]}; // error
constinit int* a4 = b1 + 5; // error
constinit int a5 = b1[2]; // error
struct P { int a, b; int c[2]; }; P ps[3]; P one;
constexpr int a6 = ps[1].b; // error
constexpr int a7 = one.b; // error
constexpr int* a8 = &one.c[3]; // error
constexpr int a9 = *b1; // error
constexpr int b0 = b1[1] + 1; // error
constexpr bool c1 = b1[1] == 0; // error
constexpr int id(int a) { return a; } constexpr const int& rid(const int& a) { return a; }
constexpr int c2 = id(b1[1]); // error
constexpr int c4 = id(one.a); // error
constexpr int first(const int* p) { return *p; }
constexpr int c5 = first(b1); // error
constexpr int nx(const int* p, int n) { return n < 0 ? 0 : p - p; }
constexpr int c7 = nx(b1, 3);
int gn; constexpr int c8 = id(gn); // error
constexpr int c9 = nx(b1, gn); // error
thread_local int tl; constexpr int* d1 = &tl; // error
void f(int n, P q) {
  P l; int m[2][2];
  constexpr int* a = &l.b; // error
  constexpr int* b = &q.a; // error
  constexpr int* c = m[1]; // error
  constexpr int* d = &m[1][0]; // error
  constexpr int* e = l.c + 1; // error
  constexpr P* g = &l; // error
  constexpr int h = id(n); // error
  constexpr int i = l.a; // error
  constexpr int j = nx(b1, n); // error
  constexpr int k = nx(m[0], 1);
  constexpr const int* o = nullptr;
  constexpr auto p = &gn;
}
}  // namespace reads
namespace valid {
extern int un[]; int un[5]; constexpr int* p = &un[3]; constexpr int* p1 = un + 5; constexpr int* p2 = &un[5];
extern int buf[]; constexpr int* b0 = buf; int buf[7]; constexpr int* b1 = buf + 6;
struct Fx { int n; int a[]; }; extern Fx fx; 
struct F1 { int n; int a[1]; }; extern F1 fy; constexpr int* g1 = &fy.a[1];
int grid[2][3]; constexpr int* h1 = grid[1] + 3; constexpr int (*h2)[3] = grid + 2; constexpr int (*h3)[3] = &grid[2];
    constexpr int* h4 = &grid[1][3];
const int ci[3] = {1, 2, 3}; const int dyn(); const int cj[2] = {dyn(), 3}; 
struct P { int a, b; }; P ps[3]; constexpr int* i1 = &ps[2].b; constexpr P* i2 = ps + 3; constexpr P* i3 = &ps[3];
    constexpr long long i4 = &ps[2] - ps; constexpr bool i5 = &ps[2] == &ps[2]; constexpr bool i6 = (void*)ps != grid; 
constexpr const char* s1 = "abc" + 4; constexpr char s2 = "abc"[2]; constexpr const char* s3 = &"abc"[4];
void f(int n) { static int st[2]; constexpr int* a = st + 2; constexpr int b = sizeof(n); static const int k[2] = {1, 2}; int l[3];
    constexpr int d = sizeof l / sizeof l[0]; constexpr bool e = noexcept(n); constexpr int* z = false ? &n : nullptr;
    constexpr bool y = &n == &n; constexpr bool x = l + 1 != l; constexpr long long w = &l[2] - l; constexpr bool vv = &n != nullptr; }
template <class T> void t(T n) { static T st[2]; constexpr T* a = st + 2; constexpr int c = sizeof(n); constexpr T* q = &st[1];
    } template void t(int);
extern int alias1[4]; constexpr long long q1 = &alias1[3] - &alias1[0]; int alias1[4]; constexpr long long q2 = &alias1[3] - &alias1[0];
}  // namespace valid
namespace more {
typedef unsigned long long size_t;
int tab[8]; struct Node { Node* next; int v; int arr[3]; }; extern Node nodes[4]; Node nodes[4] = {{&nodes[1], 1, {}}, {nullptr, 2, {}}};
constexpr Node* tail = &nodes[3]; constexpr int* deep = &nodes[1].arr[3]; constexpr Node** pn = &nodes[2].next;
constexpr int* endp = tab + sizeof(tab) / sizeof(tab[0]); constexpr size_t cnt = endp - tab;
constexpr const int* cbegin2(const int* p) { return p; } constexpr const int* cb = cbegin2(tab);
constexpr int len(const char* s) { return *s ? 1 + len(s + 1) : 0; } constexpr int l1 = len("hello");
template <class T, size_t N> constexpr size_t count(T (&)[N]) { return N; } constexpr size_t n1 = count(tab);
template <class T, size_t N> constexpr T* fin(T (&a)[N]) { return a + N; } constexpr int* e1 = fin(tab);
    constexpr int* e2 = fin(tab) - 8; constexpr int* e3 = &fin(tab)[-1];
struct S { static int arr[3]; static constexpr int k[3] = {1, 2, 3}; int m[2]; constexpr int get() const { return m[1]; } };
    int S::arr[3]; constexpr int* s1 = S::arr + 3; constexpr int s2 = S::k[2]; constexpr S so = {{4, 5}}; constexpr int s3 = so.m[1];
    constexpr const int* s4 = &so.m[2]; constexpr int s5 = so.get();
constexpr int sum(const int* p, int n) { int r = 0; for (int i = 0; i < n; ++i) r += p[i]; return r;
    } constexpr int loc() { int a[3] = {1, 2, 3}; int* p = a; ++p; a[1] = 7; const int* const e = a + 3;
    return sum(a, 3) + *p + int(e - p); } constexpr int s6 = loc();
void f(int n, int (&ra)[4], const S& rs, S* ps) {
  constexpr size_t a = count(tab); static int st[4]; constexpr int* b = &st[3]; constexpr int* c = st + 4; static S ss;
    constexpr int* d = &ss.m[1]; constexpr const char* fn = __func__; constexpr const char* g = __FUNCTION__ + 1;
  constexpr int h = sizeof(ra) / sizeof(ra[0]); extern int ext[3]; constexpr int* i = ext + 1; constexpr int S::*pm = nullptr;
    constexpr auto lam = [](int x) { return x; }; constexpr int j = lam(3); constexpr S l{{1, 2}}; constexpr int k = l.m[1];
    constexpr int o = l.get();
  constexpr int arr[2][2] = {{1, 2}, {3, 4}}; constexpr int q = arr[1][0]; const int cn = 4; constexpr int r = cn; const S cs{{3, 4}};
    static constexpr int sa[2] = {5, 6}; constexpr const int* t = sa + 1; constexpr int u = *t; constexpr int w = sizeof(ps->m);
    constexpr const int* x = &sa[2]; constexpr bool y = x - sa == 2;
  enum E { A = 3 }; constexpr E z = A; constexpr int aa = __builtin_constant_p(n) ? 1 : 2; [&] { constexpr size_t zz = sizeof(n);
    constexpr int k2 = l.m[0]; static int si[2]; constexpr int* pp = si + 1; }();
}
template <int* P> struct Tp { static constexpr int* v = P; }; constexpr int* tv = Tp<&tab[2]>::v + 6; constexpr int* tw = Tp<tab>::v;
union U { int a; float b; }; constexpr U uu{3}; constexpr int ua = uu.a; extern const int later[3]; constexpr const int* lp = later + 2;
    const int later[3] = {1, 2, 3};
inline constexpr struct { int x[3]; } an = {{1, 2, 3}}; constexpr int ax = an.x[2]; constexpr const int* ap = an.x + 3;
}  // namespace more
