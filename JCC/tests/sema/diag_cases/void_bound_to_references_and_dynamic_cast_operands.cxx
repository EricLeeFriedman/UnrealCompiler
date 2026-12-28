void g();
const int& a = (void)0;                                          // error
void f() { const int& r = (g()); }                               // error
void h() { int&& r = (void)1; }                                  // error
int b = (7);
const int& c = (b);
void k() { const int& r = (int)b; int&& s = (b + 1); }
struct A { virtual ~A(); };
struct I;
struct D : A {};
A* d1() { return dynamic_cast<A*>(0); }                          // error
A* d2(I* p) { return dynamic_cast<A*>(p); }                      // error
A* d3(int* p) { return dynamic_cast<A*>(p); }                    // error
A* d4(A v) { return dynamic_cast<A*>(v); }                       // error
D* d5(A* p) { return dynamic_cast<D*>(p); }
A* d6(D (&v)[2]) { return dynamic_cast<A*>(v); }
void* d7(A* p) { return dynamic_cast<void*>(p); }
int& e = {1};                                                    // error
A& f1 = {};                                                      // error
int& g1{2};                                                      // error
int& h1 = {b};
const int& i1 = {1};
A av;
A& j1{av};
const A& k1 = {};
int&& l1 = {1};
int (&m1)[2] = {*(int (*)[2])0};
