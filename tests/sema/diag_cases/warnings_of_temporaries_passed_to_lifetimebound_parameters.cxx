// flags: -Wdangling
#define LB [[clang::lifetimebound]]
struct S { int x; S(); S(const char*); ~S(); const char* get() const; };
const S& pick(const S& a LB, const S& b); const int& maxi(const int& a LB, const int& b LB); const char* str(const S& s LB); const char* chars(const char* p LB);
const S& decl_only(LB const S& a); int* of(int* p LB); template<class T> const T& tmax(const T& a LB, const T& b LB);
struct M { const S& m(const S& a LB) const; static const S& st(const S& a LB); const S& operator()(const S& a LB) const; };
S mk(); S& lr(); M mm();
void f(int i, M m) {
    const S& a = pick(mk(), lr()); // error
    const S& b = pick(lr(), mk());
    const int& c = maxi(i, 1); // error
    const int& d = maxi(i, i);
    const char* e = str(mk()); // error
    const char* g = str(lr());
    const char* h = str("abc"); // error
    const S& j = pick("abc", lr()); // error
    const char* k = chars(mk().get());
    const char* l = chars("abc");
    const S& n = decl_only(mk()); // error
    const int& o = tmax(1, i); // error
    const int& q = tmax(i, i);
    const S& r = m.m(mk()); // error
    const S& s = M::st(mk()); // error
    const S& t = m(mk()); // error
    S u = pick(mk(), lr());
    int v = maxi(i, 1);
    const S& x = pick(static_cast<S&&>(mk()), lr()); // error
    const char* y = str(pick(mk(), lr())); // error
    a = pick(mk(), lr()), e = str(mk()); // error
}
