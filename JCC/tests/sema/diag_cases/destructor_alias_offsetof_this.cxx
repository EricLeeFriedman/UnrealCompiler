struct A { ~A(); };
extern ~A(); // error
struct S { template<int> friend A::~A(); }; // error
struct T { friend A::~A(); };
typedef int E;
struct F { typedef int C; };
struct F::C {}; // error
namespace NS { template<class T> class C {}; struct D; }
struct U { friend class NS::C; }; // error
struct V { template<class T> friend class NS::C; };
struct NS::D {};
struct B { int a[2]; int n; struct { int x[2]; } s; };
int f() { return __builtin_offsetof(B, a[0]) + __builtin_offsetof(B, s.x[1]); }
int g() { return __builtin_offsetof(B, n[0]); } // error
int h() { return __builtin_offsetof(int, a); } // error
struct W { W* f() { decltype(this) x = this; return x; } };
void i() { decltype(this) x; } // error
