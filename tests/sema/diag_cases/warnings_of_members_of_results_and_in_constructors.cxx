// flags: -Wdangling -Wreturn-stack-address
struct S { int n; int a[3]; int& r; static int sn; int* p; S(); ~S(); const char* get() const [[clang::lifetimebound]]; const char* raw() const; };
S mk(); S& ref(); S& lr();
const S& fs(const S& s [[clang::lifetimebound]]); S& ms(S&& s [[clang::lifetimebound]]); const S& nb(const S&);
struct H { S s; const H& get() const [[clang::lifetimebound]]; }; H mh();
struct V { V(); V(const S& s [[clang::lifetimebound]]); };
void f() {
    const int* a = &fs(mk()).n; // error
    const int* b = fs(mk()).a; // error
    const int& c = fs(mk()).n; // error
    int& g = ms(mk()).r;
    const int* h = &fs(mk()).sn;
    int* i = fs(mk()).p;
    int j = fs(mk()).n;
    const int* k = &nb(mk()).n;
    const int* l = &fs(ref()).n;
    const int* m = mh().get().s.a; // error
    const int* o = &mh().get().s.n; // error
    int& r = ms(mk()).n; // error
}
const int& r1() { return fs(mk()).n; } // error
struct A { V v; A(const S& s) : v(s) {} A(S s, int) : v(s) {} A(S& s, char) : v(s) {} A(int) : v(lr()) {} }; // error
struct B { const char* p; B(S s) : p(s.get()) {} B(const S& s, int) : p(s.get()) {} B(S s, char) : p(s.raw()) {} B(S* s) : p(s->get()) {} B(char) : p(lr().get()) {} }; // error
struct C { S s; const char* p; C(S a) : s(a), p(s.get()) {} };
struct [[gsl::Owner]] Po { char b[4]; }; struct Pn { int k; char b[4]; };
struct Pa { int* v; Pa(int s) : v(&s) {} }; // error
struct Pb { int& v; Pb(int s) : v(s) {} }; // error
struct Pc { const char* v; Pc(Pn s) : v(s.b) {} }; // error
struct Pd { const char* v; Pd(Po s) : v(s.b) {} };
struct Pe { int* v; Pe(int* s) : v(s) {} };
struct Pf { int* v; Pf(int& s) : v(&s) {} };
struct Pg { int** v; Pg(int* s) : v(&s) {} }; // error
struct Rn { int& r; int v; static int st; };
struct Ph { int& v; Ph(Rn s) : v(s.r) {} };
struct Pi { int* v; Pi(Rn s) : v(&s.r) {} };
struct Pj { int* v; Pj(Rn s) : v(&s.v) {} }; // error
struct Pk { int* v; Pk(Rn s) : v(&s.st) {} };
