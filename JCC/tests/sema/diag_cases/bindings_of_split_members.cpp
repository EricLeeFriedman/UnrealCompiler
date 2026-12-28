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
struct U1 { union { int u; float f; }; }; struct D1 : U1 { int d; }; void b1() { auto [w] = D1(); }  // error
struct D4 : B, U1 {}; void b2() { auto [w] = D4(); }  // error
struct V1 : E, B {}; void b3() { auto [w] = V1(); }
struct P1 { int : 3; }; struct D9 : P1 { int d; }; void b4() { auto [w] = D9(); }
