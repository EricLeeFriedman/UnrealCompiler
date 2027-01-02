// A local reference bound to what the running function has needs a capture; one bound to a static object needs none.
struct V { int n; void Init(int); };
int g_table[4];
V g_one;
void a(V* q) { V& d = q[0]; auto l = [](int) { d.Init(1); }; (void)l; }  // error
void b(V* q) { V& d = *q; auto l = [] { return d.n; }; (void)l; }  // error
void c() { V v = {}; int& r = v.n; auto l = [] { return r; }; (void)l; }  // error
void d() { V v = {}; V& x = v; V& y = x; auto l = [] { return y.n; }; (void)l; }  // error
void e() { V& one = g_one; int& first = g_table[0]; auto l = [] { return one.n + first; }; (void)l; }
void f(V* q) { V& d = q[0]; auto l = [&] { return d.n; }; auto m = [&d] { return d.n; }; (void)l, (void)m; }
void g() { const int& r = 5; auto l = [] { return r; }; (void)l; }
