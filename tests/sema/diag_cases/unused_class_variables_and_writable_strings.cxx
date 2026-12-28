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
