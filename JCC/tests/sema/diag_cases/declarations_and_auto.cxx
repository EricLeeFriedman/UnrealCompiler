namespace A { int q; }
struct S1 { using namespace A; };  // error
struct S3 { S3(); friend explicit S3::S3(); };  // error
struct S4 { friend void g() const; };  // error
struct Q { void m() const; }; struct R { friend void Q::m() const; };
void f3() { extern int y = 0; }  // error
void f4() { extern int y; }
struct S9 { thread_local int m; };  // error
struct S10 { static thread_local int m; };
void h1() { auto a[2] = {1, 2}; }  // error
void h2() { static const auto a; }  // error
void h3(const int (&b)[3]) { auto *c[3] = {}; }  // error
void h4(const int (&b)[3]) { auto (&r)[3] = b; auto [x, y, z] = b; }
void n1() { auto p = new auto{1, 2}; }  // error
void n2() { auto p = new auto; }  // error
void n3() { auto p = new auto(1); auto q = new auto{2}; delete p; delete q; }
void n4() { auto p = new (auto)(1, 2, 3); }  // error
template <class... T> void n5(T... t) { auto p = new auto(t...); }
void l1() { int x = 0; auto l = [x](int x) { return x; }; }  // error
void l2() { int x = 0; auto l = [y = x](int y) { return y; }; }  // error
void l3() { int x = 0; auto l = [](int x) { return x; }; auto m = [=](int x) { return x; }; auto n = [&x](int y) { return x + y; }; }
void n6() { new const auto; }  // error
void n7() { new auto[2]; }  // error
void n8() { delete new const auto(1); }
