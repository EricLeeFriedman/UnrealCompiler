// flags: -Wunused-variable -Wwritable-strings
struct Plain { int a; };
union U { int a; char b; };
struct Ends { ~Ends(); };
struct Made { Made(); };
struct [[maybe_unused]] Quiet { int a; };
struct [[gnu::warn_unused]] Told { Told(); ~Told(); };
void a() { Plain x; } // error
void b() { U u; } // error
void c() { Plain x = {1}; } // error
void d() { Ends e; Made m; Quiet q; }
void e() { Told t; } // error
void f() { char* p = "x"; (void)p; } // error
void g() { wchar_t* w = L"y"; (void)w; } // error
void h() { const char* c = "z"; char a[] = "q"; (void)c; (void)a; }
struct S { int a; char* c; };
S s = {1, "a"}; // error
char* gp = "g"; // error
char* arr[] = {"a"}; // error
char* r() { return "x"; } // error
void take(char*);
void call() { take("z"); } // error
enum Name_ { NoName };
struct Named { int a; Named() = default; Named(Name_ n) : a(n) {} };
struct Seen { int n; };
Seen seen();
struct From { From(const Seen&); int a; };
void i() { Named n = NoName; Seen _ = seen(); int _ = 0; }
void j(Seen v) { From w = v; From x = seen(); }
void k() { Seen s = seen(); } // error
struct Cx { int a; constexpr Cx(int i) : a(i) {} };
void l() { Cx x(3); } // error
template <class T> void m() { T t; int i; } // error
struct Takes { Takes(char*); };
void n() { Takes t("x"); } // error
struct Counted { int n; Counted() = default; Counted(int); constexpr Counted(int a, int b) : n(a + b) {} };
void counted() {
    Counted a;  // error
    Counted b(1);
    Counted c{1};
    Counted d = Counted(2);
}
struct Sent { int a; }; Sent send();
struct Closes { ~Closes(); int a; }; Closes closed();
struct Grounded { constexpr Grounded() {} }; struct OnGround : Grounded { int x = 0; };
struct Generic { template <class T> constexpr Generic(T) {} constexpr Generic() {} };
struct Keeper { Generic t; };
void refs(Sent m) {
    const Sent& r1 = send();  // error
    int&& r2 = 2;  // error
    const int& r3 = m.a;  // error
    const Closes& r4 = closed();
    auto l1 = [] { return 1; };  // error
    auto l2 = [m] { return m.a; };
    int n = 1;
    auto l3 = [n] { return n; };  // error
    OnGround b;  // error
    Keeper h;  // error
}
template <class T> void dependent(T t) {
    T a = t;  // error
    T* p = nullptr;  // error
    auto b = t;  // error
    const T& r = t;  // error
    T c;  // error
}
void use_dependent() { dependent(1); }
struct KeptElsewhere { KeptElsewhere(); ~KeptElsewhere(); };
typedef KeptElsewhere KeptAlias;
struct HoldsKept { KeptAlias kept; void look() const { const KeptAlias& same = kept; } };  // error
