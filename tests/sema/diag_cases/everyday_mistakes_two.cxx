enum class E { Idle, Run };
enum U { Ua };
struct B { int Health; void Destroy(); };
struct C : B {
    void f() {
        auto a = [] { return Health; };               // error
        auto b = [] { Destroy(); };                   // error
        auto c = [this] { Destroy(); return Health; };
        auto d = [=] { return Health; };
    }
};
void f1() { E s = Idle; }                             // error
void f2() { E s = E::Idle; U u = Ua; }
template <class T> struct V { T* Data; void Add(const T&); void Empty(); T& operator[](int); };
struct S { V<int> A; void f() const { A.Empty(); } }; // error
void f3(E s, V<int> a) { a.Add(s); }                  // error
void f4(E s, V<int> a) { a[s] = 1; }                  // error
struct Vec { float X; };
void f5(Vec v) { for (auto x : v) {} }                // error
void f6(V<int>* a) { for (auto x : a) {} }            // error
void f7() { for (auto x : 5) {} }                     // error
void f8(E s) {
    switch (s) {
        case 0: break;                                // error
        case E::Run: break;
    }
}
void f9(int n) {
    switch (n) {
        case E::Idle: break;                          // error
        case Ua + 1: break;
    }
}
struct P { int a, b; };
void f10(P p) { auto [x, y, z] = p; }                 // error
void f11(int n) { auto [x, y] = n; }                  // error
void f12(P p) { auto [x, y] = p; }
struct I { virtual void v() = 0; };
void f13(I i) {}                                      // error
void f14(I& i, I* p) {}
