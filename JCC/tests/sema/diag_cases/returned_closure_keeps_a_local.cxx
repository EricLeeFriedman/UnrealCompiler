// flags: -Wreturn-stack-address -Werror
// A closure returned as itself that refers to a local of the function it leaves.
auto a() { int x = 0; return [&x] { return x; }; } // error
auto b() { int x = 0; return [&] { return x; }; } // error
auto c(int n) { return [&] { return n + 1; }; } // error
auto d() { int x = 0; return [x] { return x; }; }
auto e() { static int x = 0; return [&] { return x; }; }
auto f() { const int x = 1; return [&] { return x; }; }
auto g() { return [&] { int y = 0; return y; }; }
auto h() { int x = 0; return [&] { return 1; }; }
auto i() { int x = 0; return [&] { return sizeof(x); }; }
auto j() { int x = 0; return [&, x] { return x; }; }
auto k() { int x = 0; return [&] { int x = 1; return x; }; }
auto l() { int x = 0; return [&] { struct Z { int x; }; Z z{1}; return z.x; }; }
