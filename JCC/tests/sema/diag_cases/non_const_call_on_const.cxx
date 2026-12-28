struct S { int v; void m(); int get() const; int& at(); const int& at() const; static void st(); template<class T> void tm(); };
void f1(const S s) { s.m(); }  // error  // error
void f2(const S& s) { s.m(); }  // error  // error
void f3(const S* s) { s->m(); }  // error  // error
struct T { void m(); void g() const { m(); } };  // error  // error
struct U { S s; void g() const { s.m(); } };  // error  // error
struct V { S* p; mutable S q; void g() const { p->m(); q.m(); } };
void ok(const S s, S t, const S* p) { s.get(); s.at(); s.st(); t.m(); const_cast<S&>(s).m(); const_cast<S*>(p)->m(); p->get(); }
struct W { void m(); void g() { m(); } void h() const { auto l = [] { W w; w.m(); }; const_cast<W*>(this)->m(); } };
struct X { S a[2]; S* b; void g() const { b[0].m(); (*b).m(); } void h() { a[0].m(); } };
struct Y { void m(this const Y& self); }; void y(const Y c) { c.m(); }
typedef void Fn() const; struct Z { Fn m; }; void z(const Z c) { c.m(); }
template<class T> struct H { T t; void g() const { t.m(); } };
