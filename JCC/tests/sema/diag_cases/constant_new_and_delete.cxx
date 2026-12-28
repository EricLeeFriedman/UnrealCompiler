struct S { int* p; constexpr ~S() { delete p; } };
constexpr int* leak = new int(3);  // error
constexpr int f1() { int* p = new int(1); return *p; }
static_assert(f1() == 1);  // error
constexpr int f2() { int* p = new int(1); delete p; return *p; }
constexpr int v2 = f2();  // error
constexpr int f3() { int* p = new int(1); delete p; delete p; return 1; }
constexpr int v3 = f3();  // error
constexpr int f4() { int* p = new int[2]{}; delete p; return 1; }
constexpr int v4 = f4();  // error
constexpr int f5() { int x = 1; delete &x; return 1; }
constexpr int v5 = f5();  // error
constexpr int f6() { S s{new int(4)}; return *s.p; }
constexpr int v6 = f6();
constexpr int f8(int n) { int* p = new int[n]{}; int r = n; delete[] p; return r; }
constexpr int v8 = f8(3);
constexpr int v9 = f8(-1);  // error
constexpr int va = f8(0);
struct B0 { constexpr ~B0() {} };
struct B1 : B0 { int x = 1; };
constexpr int fc() { B0* b = new B1; delete b; return 1; }
constexpr int vc = fc();  // error
struct T { int* p; constexpr T(int v) : p(new int(v)) {} constexpr ~T() { delete p; } constexpr int get() const { return *p; } };
static_assert(T(5).get() == 5);
constexpr int w = T(6).get();
struct W { int* p; constexpr W() : p(new int(1)) {} constexpr ~W() { delete p; } };
constexpr W kept;  // error
struct F { int v; constexpr F() : v(0) { int* p = new int(1); v = *p; delete p; } };
constexpr F freed;
