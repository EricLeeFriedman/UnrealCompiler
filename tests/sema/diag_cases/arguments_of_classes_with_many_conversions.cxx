// Arguments that one of several constructors and conversion functions makes best, and three that two make equally well.
template<class T> T&& dv() noexcept;
namespace a { struct C3; struct C0 { operator C3&() const; operator C3() const; }; struct C2 : C0 { }; struct C3 { C3(const C3&); template<class T> C3(T&&); };
 void f(C3&&); void z(const C2& c) { f(c); }
 void z1(const C2& c) { C3&& r = c; }
 void z2(const C0& c) { f(c); }
 void z3(const C0& c) { C3&& r = c; } }
namespace b { struct C2; struct C3; struct C0 { template<class T> C0(T&&); operator C3() &; operator const C2&() const; };
struct C1 : C0 { C1(int); C1(const C3&); }; struct C2 : C1 { C2(C2&&); C2(const C1&); operator C0() const; }; struct C3 : C0 { C3(const C3&); C3(C1&&); explicit operator C2() const; };
 void f(C1&&); void z(const C3& c) { f(c); }
 void z1(const C3& c) { C1&& r = c; } }
namespace b2 { struct C1; struct C2; struct C0 { operator const C2&() const; }; struct C3 : C0 {}; struct C1 { C1(const C3&); }; struct C2 : C1 { };
 void f(C1&&); void z(const C3& c) { f(c); }
 void z1(const C3& c) { C1&& r = c; } }
namespace c { struct C1; struct C3; struct C2 { explicit operator C3() const; }; struct C3 { template<class T> C3(T&&); }; 
 void f(const C3&, int); void z(const C2& c) { f(c, 1); const C3& r = c; } }
namespace d { struct C3; struct C2 { operator const C3&(); }; struct C1 { C1(C2&); C1(int); }; struct C3 : C1 { C3(const C3&); C3(C2&); };
 void f(C1&&); void z(C2& c) { f(c); } void z1(C2& c) { C1&& r = c; } }
namespace e { struct C1; struct C0 { C0(const C0&); C0(C0&&); explicit C0(C1); }; struct C1 : C0 { template<class T> C1(T&&); using C0::C0; operator const char*() &&; operator int() const; };
 void f(C0, long); void z() { f(dv<C1>(), 1); f(dv<const C1>(), 1); } void z1(const C1& c) { f(c, 1); C0 x = c; } }
namespace g { struct C0 { operator void*() const; }; struct C1 : C0 { operator C0&() const; operator double(); operator double() const; }; void f(double); void f(int&&); void z() { f(dv<C1>()); } }
namespace h { struct C1 { operator double(); operator double() const; }; void f(double); void f(int&&); void z() { f(dv<C1>()); } void z1() { int&& r = dv<C1>(); double&& s = dv<C1>(); } }
struct C2 { template<class T> operator T() const; };
struct C0 { template<class T> C0(T&&); };
struct P3 { template<class T> P3(T&&); P3(const P3&); }; void fp(P3); void z1(const C2& c) { fp(c); } // error
struct P4 : C0 { using C0::C0; }; void fp(P4); void z2(const C2& c) { P4 x = c; } // error
struct P5 : C0 { using C0::C0; P5(const P5&); }; void z3(const C2& c) { P5 x = c; } // error
struct Q2 { operator struct Q3() const; };
struct Q0 { Q0(const Q2&); };
struct Q3 : Q0 { using Q0::Q0; }; void z4(const Q2& c) { Q3 x = c; }
struct Q5; struct Q6 { operator Q5() const; }; struct Q4 { Q4(const Q6&); }; struct Q5 : Q4 { using Q4::Q4; Q5(const Q5&); }; void fq(const Q5&); void z5(const Q6& c) { Q5 x = c; fq(c); }
