// flags: -Wdangling -Wreturn-stack-address
#define LB [[clang::lifetimebound]]
struct St{ char buf[4]; St(); ~St(); const char* get() const LB; const char* operator*() const LB; const char& operator[](int) const LB; operator const char*() const LB; St* self() LB; };
struct V{ V(); V(const St& s LB); const char* d; };
const char* pick(const St& s LB); V make(const St& s LB); struct H{ St s; St& r; }; St& lr();
const char* a(){ St s; return s.get(); } // error
const char* b(St s){ return *s; } // error
const char* c(){ St s; return s; } // error
const char& d(){ St s; return s[0]; } // error
const char* e(){ St s; return pick(s); } // error
V f(){ St s; return s; } // error
V g(){ St s; return V(s); } // error
V h(){ St s; return make(s); } // error
V i(St s){ return {s}; } // error
const char* j(){ St s; return s.self()->get(); } // error
const char* k1(){ static St s; return s.get(); }
const char* k2(St& s){ return s.get(); }
const char* k3(St* s){ return s->get(); }
const char* k4(){ St& s = lr(); return *s; }
V k5(St& s){ return s; }
V k6(){ V v; return v; }
St k7(){ St s; return s; }
const char* k8(const St& s){ return pick(s); }
const char* l(){ St s; auto f = [&]{ return s.get(); }; return f(); }
const char* k10(){ H h{St(), lr()}; return h.r.get(); }
St mk(); V gs(); bool cc(); int num(); V fv(const St& s LB); const int& fr(const int& a LB, const int& b LB); extern int gi;
void more(St s) {
    V a = cc() ? V(mk()) : V(s); // error
    V b = cc() ? fv(s) : fv(mk()); // error
    V d = (num(), fv(mk())); // error
    V e = V(fv(mk())); // error
    V f = static_cast<V>(mk()); // error
    V g = (V)mk(); // error
    auto h = new V(mk()); // error
}
auto mm() { return fv(mk()); } // error
const int& nn(int a) { return fr(a, gi); } // error
// (A cast to another class makes an object that may keep nothing.)
struct W { W(const St&); }; struct U { U(const St& s LB); U(const W&); };
void cast_elsewhere() { U a = static_cast<W>(mk()); U b = (W)mk(); }
U cast_returned() { St x; return (W)x; }
struct R { R(const St&); operator const St&() const; };
void cast_converted() { U a = static_cast<const St&>(R(mk())); }
