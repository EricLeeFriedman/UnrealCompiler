struct B { int b; }; struct D : B { int d; }; struct E {}; struct F : E { int d; }; struct G : B {};
void g4(D d) { auto [w] = d; }  // error
void g5(D d) { auto [w, v] = d; }  // error
void g6(F f) { auto [w] = f; }
void g7(G g) { auto [w] = g; }
struct H : G { int h; }; void g8(H h) { auto& [w] = h; }  // error
template <class T> struct TD : B { T t; };
void g9(TD<int> t) { auto [w] = t; }  // error
int h() { auto x = [] {}; struct A : decltype(x) {}; auto&& [r] = A{}; return 0; }
int i() { auto x = [] {}; struct A : decltype(x) { int n; }; auto&& [r] = A{x, 0}; return r; }
