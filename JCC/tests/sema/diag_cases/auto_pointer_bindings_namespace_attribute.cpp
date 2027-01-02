auto* h() {} // error
int* q(); auto* k() { return q(); }
auto* g() { while (true) {} } // error
namespace B [[deprecated]] {}  // (refused since clang 19, which we do not say)
namespace [[deprecated]] C {}
void f1() { int orig = 1; auto [o] = o; } // error
struct K {}; void f2() { auto [b] { [&](){} }; } // error
void f3() { auto [a] = []{}; } // error
struct S { int a; }; void f4() { S s{}; auto [a] = s.a; } // error
void f5() { S s{}; auto [a] = s; }
