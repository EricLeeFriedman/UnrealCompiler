void* operator new(unsigned long long, void* p);
struct F { F(int); };
template<class T> struct V { V(int) { T::nothing(); } };  // error
void g(V<int>);
void passed() { g(1); }
template<class T> struct W { W(int) { T::none(); } };  // error
W<char> returned() { return 1; }
template<class U> struct S {
    int a;
    operator U() const { return U(a, a); }  // error
};
void placed(void* m) { S<F> s; ::new (m) F(s); }
template<class T> struct Good { Good(int) {} operator int() const { return 1; } };
void take(Good<int>);
Good<int> fine() { take(1); Good<int> g = 2; return g + 1; }
// A default argument that no call uses reads no body.
template<class T> void member_of(T* p) { p->ref; }
template<class T> struct Holder { Holder(T* p) { member_of(p); } };
class Incomplete;
class User { void parent(Holder<Incomplete> = 0); };
// A member's initializer that converts by a conversion function.
template<class U> struct Made {
    int a;
    operator U() const { return U(a, a); }  // error
};
struct G { G(int); };
struct Keeper { G g; Keeper(Made<G>& m) : g(m) {} };
// A default member initializer that no constructor here uses reads no body.
struct Forward;
template<class T> struct Strong { Strong(decltype(nullptr)) { static_assert(sizeof(T) > 0, ""); } };
struct Editor { Strong<Forward> node = nullptr; Editor(); };
