// flags: -Wdangling -Wreturn-stack-address
#define LB [[clang::lifetimebound]]
struct Str{ char b[4]; Str(); Str(const char*); ~Str(); const char* operator*() const LB; };
struct V{ const char* p; V(); V(const char* s LB); V(const Str& s LB); V(const char* s LB, int n); V(int i, const Str& s); V& operator=(const char* s LB); const char*data()const; };
Str mk(); V make(const Str& s LB); V byv(const char* p LB); int count(const Str& s LB); V g(); Str& lr();
void f(){
    V a(mk()); // error
    V b{mk()}; // error
    V c = mk(); // error
    V d = V(mk()); // error
    V e(*mk()); // error
    V f2(*mk(), 3); // error
    V g2(1, mk());
    V h = make(mk()); // error
    auto i = make(mk()); // error
    V j = byv(*mk()); // error
    auto l = V(mk()); // error
    V n(lr()); V o(*lr()); V p(a); V q = make(lr()); V r = a; V s("x");
    const V& t = V(mk()); // error
    V u = V{*mk(), 1}; // error
}
V ret(){ return mk(); } // error
V ret2(){ return V(mk()); } // error
struct W{ V v; W():v(mk()){} W(int):v(*mk()){} }; // error
void kept() { V n(lr()); V o(*lr()); V a; V p(a); V q = make(lr()); V r = a; V s("x"); V t = lr(); const V& u = V("x"); V w(*lr(), 3); }
V kept_returned(V a) { return a; } V kept_made() { return make(lr()); }
struct Tn { int n; }; Tn tn();
const int& a1() { return tn().n; } // error
const int& a2(int n) { return 3 + n; } // error
const int& a3(int x) { return -x; } // error
const int& a4(int& n) { return n; } const int& a5(Tn& t) { return t.n; } const int& a6(int* p) { return *p; }
