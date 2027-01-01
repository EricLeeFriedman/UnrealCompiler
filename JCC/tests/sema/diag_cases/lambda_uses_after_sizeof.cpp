// A local used outside the operand of "sizeof" (and its like) in a lambda that does not capture it, after one of them.
struct S { int a; int m() { return 0; } };
int f(int i) { return [] { return sizeof i + i; }(); } // error
int g(int i) { return [] { return static_cast<int>(sizeof(i)) + i; }(); } // error
int h(int i) { return [] { return sizeof i < i; }(); } // error
int k(int i) { return [] { return decltype(i)(0) + i; }(); } // error
void unevaluated(int i, S s, S* p, int (&r)[4]) {
  auto a = [] { return sizeof i; };
  auto b = [] { return sizeof(i) + sizeof s.a + sizeof p->a + sizeof *p + sizeof r[0] + sizeof(decltype(i)) + alignof(decltype(s)) + noexcept(s.m()) + sizeof(decltype(i + i)); };
  auto c = [] { return decltype(s.a)(1) + noexcept(i + i); };
  auto d = [] { return sizeof i++ + sizeof(i + i) + sizeof -i; };
}
int n(int i) { return [] { return noexcept(i) && i; }(); } // error
