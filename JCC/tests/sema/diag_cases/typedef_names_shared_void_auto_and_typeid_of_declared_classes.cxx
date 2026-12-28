int f; typedef int f;                                            // error
typedef int f2; void f2();                                       // error
void f3(); typedef int f3;                                       // error
typedef int f4; int f4;                                          // error
typedef int F(); F f5; void use5() { f5(); }
typedef struct S6 {} S6;
typedef int T7; typedef int T7;
struct S8 {}; typedef struct S8 S8;
namespace n { typedef int v; } int v;
void g();
void a() { auto d(g()); }                                        // error
void b() { auto d{g()}; }                                        // error
int h(); void c() { auto d(h()); auto e{h()}; }
namespace std { class type_info; }
class X;
void t1() { (void)typeid(X); }                                   // error
void t2(X& x) { (void)typeid(x); }                               // error
void t3() { (void)typeid(X&); }                                  // error
void t4(X* x) { (void)typeid(x); (void)typeid(X*); }
struct Y {}; void t5(Y y) { (void)typeid(y); (void)typeid(const Y&); }
void t6() {
    X x;                                                         // error
    (void)typeid(x);
}
extern X ex;
void t7() { (void)typeid(ex); }                                  // error
