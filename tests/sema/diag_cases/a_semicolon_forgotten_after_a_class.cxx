struct A { int x; } // error
void f() {}
struct B { B(); } // error
B::B() {}
enum C { X } // error
int y = 0;
class D {} // error
class E : public D {};
struct F {} // error
static int z;
struct G {} // error
namespace N {}
struct H {} h; struct I {} static i; struct J {} const j = {}; struct {} typedef K;
enum L { M } constexpr l = M; struct O {} volatile o; struct P {}* p; struct Q { int q; } inline qq;
struct MP1 { int x; } const MP1::*mp1 = 0;
struct MP2 { struct B { int x; }; } MP2::B::*mp2;
void mp() { struct C { int c; } C::*m = 0; }
