// Arguments, and references, that constructors and conversion functions make equally well.
template<class T> T&& dv() noexcept;
namespace a { struct C2; struct C1 { operator C2() const; operator const C2&() const&; }; struct C2 { C2(); C2(C1); }; void f(C2); void z(const C1& c) { f(c); C2 x = c; } } // error
namespace b { struct C2; struct C1 { operator C2() const; }; struct C2 { C2(); C2(C1); }; void f(C2); void z(const C1& c) { f(c); C2 x = c; } } // error
namespace c { struct C1 { template<class T> operator T() const; }; struct C0 { C0(const C1&); }; void f(const C0&); void z(const C1& c) { f(c); f(dv<const C1>()); const C0& x = c; } }
namespace d { struct C1 { template<class T> operator T() const; }; struct C0 { template<class T> C0(T&&); }; void f(const C0&); void g(C0); void z(const C1& c) { f(c); f(dv<const C1>()); g(c); g(dv<const C1>()); } } // error
namespace e { struct C1 { operator int() const; }; struct C2 : C1 { operator int&&() const; }; void f(const int&); void z(const C2& c) { f(c); f(dv<const C2>()); const int& r = c; } } // error
namespace e2 { struct C2 { operator int() const&; operator int&&() const&; }; void f(const int&); void z(const C2& c) { f(c); const int& r = c; } } // error
namespace g { struct C3; struct C0 { operator C3() const; }; struct C1 : C0 {}; struct C3 { C3(const C1&); }; void f(C3&&); void z(const C1& c) { f(c); f(dv<const C1>()); C3&& r = c; } } // error
namespace g2 { struct C3; struct C0 { operator C3() const; }; struct C1 : C0 {}; struct C3 { C3(const C1&); template<class T> C3(T&&); }; void f(C3&&); void h(C3); void z(const C1& c) { f(c); f(dv<const C1>()); C3&& r = c; h(c); h(dv<const C1>()); } } // error
namespace h { struct C0 { template<class T> C0(T&&); }; struct C2 { template<class T> operator T() const; }; struct C3 : C0 { using C0::C0; C3(const C3&); }; void f(C3); void z(const C2& c) { f(c); f(dv<const C2>()); } } // error
namespace e3 { struct C2 { operator int() const&; operator int&&() const&; operator double() const; }; void f(int&&); void z(const C2& c) { f(c); int&& r = c; } } // error
namespace e4 { struct C2 { operator int() const; operator int&&(); }; void f(int&&); void z(C2& c) { f(c); int&& r = c; const int& q = c; } }
namespace e5 { struct C2 { operator int&() const; operator int&&() const; }; void f(int&&); void g(const int&); void z(C2& c) { f(c); g(c); int&& r = c; const int& q = c; } }
namespace e6 { struct C2 { operator int&() const&; operator int&() &&; operator int() const& = delete; }; void g(const int&); void z(C2& c) { g(c); const int& q = c; } }
namespace e7 { struct C2 { operator int&() const&; operator long&() const&; }; void g(const int&); void z(C2& c) { g(c); const int& q = c; } }
namespace e8 { struct C2 { operator int() const&; operator long() const&; }; void g(const int&); void z(C2& c) { g(c); const int& q = c; } }
namespace e9 { struct C2 { operator int() const&; operator const int&&() const&; }; void g(const int&); void h(int&&); void z(C2& c) { g(c); const int& q = c; h(c); } } // error
namespace f1 { struct C2 { operator int&() const&; operator const int&() const&; operator long() const; }; void g(const int&); void z(C2& c) { g(c); const int& q = c; } } // error
namespace f2 { struct C2 { operator int*() const&; operator int*const&() ; operator void*&(); }; void g(int*const&); void h(void*const&); void z(C2& c, const C2& d) { g(c); g(d); h(c); h(d); } }
namespace f3 { enum E {}; struct C2 { operator E() const; operator int() const; }; void g(const int&); void h(const E&); void k(const long&); void z(C2& c) { g(c); h(c); } void y(C2& c) { k(c); } } // error
