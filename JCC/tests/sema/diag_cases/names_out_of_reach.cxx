namespace N { int left; enum { a }; struct C { static int k; }; inline int in; }
namespace O { int seen; }
namespace P { inline namespace Q { int q; } }
namespace R { namespace { int hidden; } int r = hidden; }
using namespace O;
int f1() { return left; }  // error
int f2() { return a; }  // error
int f3() { return k; }  // error
int f4() { return seen; }
int f5() { return q; }  // error
int f6() { return R::hidden; }
namespace N { int f7() { return left + a; } namespace M { int f8() { return left; } } }
struct C1 { static int only; enum { e1 }; union { int u1; float u2; }; static int get(); };
int f9() { return only; }  // error
int g1() { return e1; }  // error
int g2() { return u1; }  // error
int g3() { return get(); }  // error
struct D1 { int m() { return only; } };  // error
struct B1 { int inherited; };
struct D2 : B1 { int m() { return inherited; } };
struct D3 : C1 { int m() { return only + e1 + u1 + get(); } };
struct W { union { int w1; }; struct In { int m() { return sizeof(w1); } }; int n() { return w1; } };
namespace N { void take(int); struct T {}; void of(T); }
void g4(N::T t) { of(t); }
