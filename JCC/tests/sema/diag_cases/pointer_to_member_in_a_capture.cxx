// A pointer to a member written in a capture, and the capture used in the body.
struct C { int v; void f(); };
C g; C& rg() { return g; }
int a() { return [n = rg().*(&C::v)]() { return n; }(); }
int b() { auto l = [] { return rg().*(&C::v); }; return l(); }
int c() { return rg().*(&C::v); }
int d() { return [n = &C::v]() { return rg().*n; }(); }
int e() { return [n = sizeof(&C::v)]() { return n; }(); }
int f() { return [n = (&C::v)]() { return rg().*n; }(); }
int h() { return [n = (&C::f)]() { return 1; }(); }
int i() { return [n = (&C::v == nullptr)]() { return 1; }(); }
int j() { return [&n = rg().*&C::v]() { return 1; }(); }
int k() { return [n = C::v]() { return n; }(); }  // error
