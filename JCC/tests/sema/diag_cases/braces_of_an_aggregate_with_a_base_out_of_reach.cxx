// "G{}" of an aggregate whose base, however far in, has a constructor or destructor the code may not use.
struct B { protected: B() = default; ~B() = default; };
struct D : B { int t; };
struct G : D {};
D d{}; // error
G g = G{}; // error
G h{}; // error
void f() { G{}; } // error
G e() { return {}; } // error
struct P { B b; };
G plain; 
struct B2 { B2() = default; };
struct D2 : B2 { int t; };
D2 ok{};
struct B3 { protected: B3() {} };
struct D3 : B3 { using B3::B3; int t; };
D3 inherited{};
