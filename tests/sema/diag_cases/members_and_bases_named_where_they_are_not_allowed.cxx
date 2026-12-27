// Members and bases named where they are not allowed, and the same words where they are.
struct B { int b; B(int); B(); virtual ~B(); };
struct T { T(int); T(); };
struct D : B { T T; D() : B(1), T(2) {} D(int) : D() {} };
struct D2 : public virtual B { D2() : B(1) {} };
struct D3 : D2 { D3() : B(2) {} };
struct D4 : D3 { D4() : B(3), D3() {} };
typedef B BA; struct D5 : BA { D5() : BA(4) {} D5(int) : B(3) {} };
template <class X> struct Tb { int x; static int s; Tb(X); static int f() { return sizeof(x) + __builtin_offsetof(Tb, x) + s; }
  static int g() { return noexcept(x) ? 1 : 0; } static int h() { Tb q(1); return q.x; }
  static int i() { struct L { int x; int k() { return x; } }; return L{3}.k(); } static int j(int x) { return x; }
  static int k() { int x = 3; return x; } static int m() { return [](Tb& t) { return t.x; }(*(Tb*)0); }
  static auto n() { return &Tb::x; } static int o() { return alignof(decltype(x)); }
  static int d(int a = sizeof(x), int b = s) { return a + b; } };
template struct Tb<int>;
struct D6 : Tb<int> { D6() : Tb(1) {} D6(int) : Tb<int>(2) {} };
template <class U> struct D7 : Tb<U> { D7() : Tb<U>(1) {} D7(int) : D7::Tb(2) {} };
template struct D7<int>;
class A { int x; void f(); protected: int y; class In; };
class A::In : A { using A::x; using A::f; };
class Fr; class A2 { int z; friend class Fr; }; class Fr : A2 { public: using A2::z; };
struct Ab { virtual int p() = 0; }; struct Im : Ab { int p(); }; Ab& r1(); Ab* r2() { return nullptr; } Ab decl1(); 
struct NP { int n; }; struct NQ : NP { int m; }; NP* up(NQ* q) { return dynamic_cast<NP*>(q); } NQ* same(NQ* q) { return dynamic_cast<NQ*>(q); } NP& upr(NQ& q) { return dynamic_cast<NP&>(q); }
void* vv(B* b) { return dynamic_cast<void*>(b); } D* dd(B* b) { return dynamic_cast<D*>(b); }
struct St { static const int a[]; static int b; static const char* const c; typedef int I; static I d; static int (*fp)(int); static struct Nst e; };
const int St::a[] = {1, 2}; int St::b = 3; const char* const St::c = ""; int St::d = 1; int (*St::fp)(int); struct Nst { int q; }; Nst St::e;
struct Nw { void* operator new(unsigned long long) = delete; void* operator new(unsigned long long, void* p) { return p; } }; Nw* nw(void* p) { return new (p) Nw; } 
struct Dv { virtual void F() = 0 {} };
struct E1 : D3 { E1() : D2() {} };  // error
struct E2 : D3 { E2() : T(1) {} };  // error
struct E3 { int x; E3(int); E3() : E3(1), x(2) {} };  // error
struct E4 { static int x; }; float E4::x;  // error
Ab e5() { throw 1; }  // error
NQ* e6(NP* p) { return dynamic_cast<NQ*>(p); }  // error
NQ& e7(NP& p) { return dynamic_cast<NQ&>(p); }  // error
class E8 { int x; void f(); }; class E9 : E8 { using E8::x; };  // error
struct F1 { int x; int f(int a = x); };  // error
template <class X> struct F2 { int x; static int f() { return x; } };  // error
struct F3 { void* operator new(unsigned long long) = delete; }; F3* f3() { return new F3; }  // error
