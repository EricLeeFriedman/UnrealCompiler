// flags: -Wconstant-conversion -Wbitfield-constant-conversion
int g(char);
int d(char c = 500); // error
template <class T> void a() { d(); }
template <class T> void b() { auto f = [] { char c = 1000; return c; }; f(); } // error
template <int N> void c() { g(N); } // error
template <int N> char i() { return N < 100 ? N : 1; } // error
template <class T> void k() { for (char c = 1000; c; ) { break; } } // error
void use() { a<int>(); b<int>(); c<300>(); i<200>(); k<int>(); }
char p() { return false ? 200 : 1; } // error
char q() { return false ? 500 : 1; }
struct B { int b : 3; bool f : 1; int t : 4; };
void l1() { B x = {8}; (void)x; } // error
void l2() { B y{.b = 8}; (void)y; } // error
void l3() { B x = {3, true, 7}; (void)x; }
void l4() { B a[] = {{3}, {8}}; (void)a; } // error
#define SET(x) x.b = 100
void m1(B& x) { SET(x); } // error
#define SC(x) char x = 1000
void m2() { SC(c); (void)c; } // error
#define OK(x) x.b = 3
void m3(B& x) { OK(x); }
template <class T> void tb(B& s) { s.b = 9; } // error
void use2(B& s) { tb<int>(s); }
