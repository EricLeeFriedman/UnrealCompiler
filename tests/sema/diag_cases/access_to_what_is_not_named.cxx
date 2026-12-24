// A private or protected member used without being named, [class.access]: a constructor, a destructor, an operator, a conversion
// function, operator new or delete, a base converted to or from.
class K { K(int); ~K(); K(const K&); K& operator=(const K&); void operator+(int); operator int(); void operator()(); int operator[](int); K* operator->(); int x; public: K(); static void operator delete(void*); };
class P { void* operator new(unsigned long long); void operator delete(void*); public: P(); };
struct D : private K { D(); };
struct B0 { int b; }; struct B1 : private B0 { int c; }; struct B2 : protected B0 {};
class CD { ~CD(); public: CD(); };
struct Has { CD c; };
class NoDef { NoDef(); };
struct HasNo { NoDef c; };
struct FromNo : NoDef { FromNo(); };
FromNo::FromNo() {}  // error
void a1() { K a(1); }  // error
void a2() { K* a = new K(1); }  // error
void a3(K& k) { K* b = new K(k); }  // error
void a4(K& k) { k + 1; }  // error
void a5(K& k) { int n = k; }  // error
void a6(K& k, K& j) { k = j; }  // error
void a7(K& k) { k(); }  // error
void a8(K& k) { k[1]; }  // error
void a9(K& k) { k->x; }  // error
void b1() { CD c; }  // error
void b2(CD* c) { delete c; }  // error
void b3(CD* c) { c->~CD(); }  // error
void b4() { new P; }  // error
void b5(P* p) { delete p; }  // error
void b6(B1& d) { B0& r = d; }  // error
void b7(B1* d) { B0* r = d; }  // error
void b8(B1* d) { B0* r = static_cast<B0*>(d); }  // error
void b9(B0* d) { B1* r = static_cast<B1*>(d); }  // error
void c1(B1* d) { B0* r = (B0*)d; }
void c3() { int B0::*m = 0; int B1::*n = m; }  // error
void c4(B1* d) { try { throw d; } catch (B0*) {} }
NoDef c5;  // error
void c6() { NoDef n; }  // error
void c7() { new NoDef; }  // error
void c8() { NoDef(); }  // error
void c9() { NoDef n[2]; }  // error
void d4(B2& d) { B0& r = d; }  // error
CD d7();
struct Mem { NoDef n; Mem() {} };  // error
void by_value(K);
void d9(K& k) { by_value(k); }  // error

namespace valid {
class K { K(int); ~K(); K(const K&); K& operator=(const K&); void operator+(int); operator int(); int operator[](int); void* operator new(unsigned long long); void operator delete(void*); friend struct Fr; friend void ff(); static K one; static K* make() { return new K(1); } static void drop(K* k) { delete k; K l(2); l = *k; l + 1; int n = l; (void)l[n]; } K() {} };
K K::one(3);
struct Fr { K k; Fr() : k(1) {} void g() { K a(1); K b(a); b = a; int n = a; delete new K(2); } };
void ff() { K a(1); }
struct Base { protected: Base(); Base(int); ~Base(); void operator=(int); operator int(); void* operator new(unsigned long long); int p; };
struct Der : Base { Der() {} Der(int) : Base(1) {} void h(Der& d) { d = 2; int n = d; } using Base::operator int; Der& operator=(int x) { Base::operator=(x); return *this; } };
void vv() { Der d; Der e(1); int n = d; }
struct Pub { int b; }; struct Priv : private Pub { friend void fr(Priv&); void in() { Pub& p = *this; Pub* q = this; Pub c = *this; } struct Nest { void m(Priv* x) { Pub* p = x; } }; };
void fr(Priv& x) { Pub& p = x; Pub* q = static_cast<Pub*>(&x); Priv* back = static_cast<Priv*>(q); }
void cc(Priv* x) { Pub* p = (Pub*)x; Priv* y = (Priv*)p; }
struct Prot : protected Pub {}; struct Below : Prot { void in(Below* x, Prot* y) { Pub* p = x; Pub* q = this; } };
struct Deeper : Below { void in(Deeper* d) { Pub* p = d; } };
struct ViaBoth : Priv, Prot {};
struct Single { static Single& get() { static Single s; return s; } private: Single(); ~Single(); };
struct Holder { static Holder h; private: Holder(); ~Holder(); }; Holder Holder::h;
template <class T> struct Wrap { T t; Wrap() {} }; struct InW { private: InW(); friend struct Wrap<InW>; }; Wrap<InW> ww;
struct Out { private: struct In { In(); In(int); }; public: In a, b; Out() : b(1) {} };
struct Agg { Der d; }; void ag() { Agg a; Agg b{}; Agg* c = new Agg(); delete c; }
struct Vb : virtual Pub {}; struct V1 : private Vb, virtual Pub {}; void vb(V1& v) { Pub& p = v; }
}
namespace more_valid {
class None { ~None(); None(const None&); };
class Empty { None nones[0]; public: Empty() {} };
struct Imm { static Imm make() { return Imm(); } int v; private: Imm() {} Imm(const Imm&); Imm& operator=(const Imm&); };
template <class T> class Ptr { T* p; Ptr(T*); template <class U> friend class Ptr; template <class U> friend Ptr<U> mk(); public: Ptr(const Ptr&); ~Ptr(); T* operator->() const { return p; } };
template <class T> Ptr<T> mk() { return Ptr<T>(new T); }
void a() { Ptr<int> p = mk<int>(); Ptr<int> q(p); }
class Cnt { protected: ~Cnt() {} public: void rel() { delete this; } Cnt() {} };
class Der : public Cnt { public: ~Der() {} }; void b() { Der d; Cnt* c = new Cnt; c->rel(); Cnt* e = new Der; }
class NoStack { ~NoStack(); public: static void kill(NoStack* n) { delete n; } }; void c() { NoStack* n = new NoStack; NoStack& r = *n; NoStack::kill(n); }
class Conv { operator int() const; public: operator double() const; explicit operator bool() const; }; bool d(Conv c) { if (c) return true; double x = c; return !c; }
class Two { void operator==(int) const; public: bool operator==(const Two&) const; }; bool e(Two a, Two b) { return a == b && a != b; }
struct Lam { private: Lam(int); int x; public: static auto f() { return [] { Lam l(1); return l.x; }(); } static Lam arr[2]; }; Lam Lam::arr[2] = {1, 2};
struct Outer { class In { In(); ~In(); friend Outer; }; In i; Outer() {} ~Outer() {} };
struct Outer2 { class In { In(); friend struct Outer2; }; In i; };
struct Df { private: Df(); friend void df(int); }; void df(int) { Df x; static Df y; new Df[3]; }
class E1 { E1(const E1&); public: E1(); E1(E1&&); }; E1 g() { E1 x; return x; } void h(E1); void i() { h(E1()); h(g()); }
class Base { protected: Base(const Base&); public: Base(); virtual ~Base(); }; class D2 : public Base { public: D2(const D2& o) : Base(o) {} D2() {} }; void j() { D2 a, b(a); }
class PrivB { public: int m; PrivB* self(); }; class User : PrivB { public: using PrivB::m; using PrivB::self; }; void k(User& u) { u.m = 1; u.self(); }
struct Tag { enum { v }; }; class Mix : protected Tag { public: int z() { return v; } friend bool operator==(const Mix& a, const Mix& b) { const Tag& t = a; return true; } }; bool l(Mix& a, Mix& b) { return a == b; }
}
