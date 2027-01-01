class A {};
enum E { e };
typedef int I;
decltype(A) x; // error
void f() { decltype(A) y; } // error
decltype(E) z; // error
decltype(I) w; // error
decltype(e) e2;
struct B { int B; } b;
decltype(b.B) u;
namespace N { struct S {}; S s; decltype(s) s2; }
decltype((b)) rb = b;
int n = sizeof(decltype(A{}));
