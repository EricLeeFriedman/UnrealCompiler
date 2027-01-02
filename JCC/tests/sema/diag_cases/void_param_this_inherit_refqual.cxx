auto l = [](const void) {}; // error
void f() { auto m = [](void) {}; }
struct A { int a; static auto f() -> decltype(this->a) { return 0; } }; // error
struct A2 { int a; auto f() -> decltype(this->a) { return a; } };
struct B { B(int); }; struct C : B {}; struct D : B {}; struct E : C, D { using B::B; }; // error
struct F : B { using B::B; }; struct G : F { using B::B; }; // error
struct H : F { using F::F; };
int&& xv(); void g() { const_cast<int&>(xv()); } // error
void h() { int&& r = const_cast<int&&>(xv()); }
struct N { N() {} ~N(); }; constexpr N arr[2] = {}; // error
struct R { void i(); void i() const &; }; // error
struct R2 { void i() &; void i() const &; void i() &&; };
struct T { explicit T(int); T(); }; void k() { T t; t = {1}; } // error
struct U { U(int); U(); }; void m() { U u; u = {1}; }
