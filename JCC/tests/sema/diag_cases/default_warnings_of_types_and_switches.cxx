// flags: -Wmissing-declarations -Wduplicate-decl-specifier -Wmicrosoft-mutable-reference -Wswitch -Winvalid-noreturn -Wreturn-type-c-linkage
static struct S1 {}; // error
static enum E1 { a1 }; // error
const struct S2 {}; // error
extern union U1 { int x; }; // error
struct T1 { virtual virtual void f(); }; // error
static union {}; // error
struct M1 { mutable int &r; }; // error
struct M2 { mutable int *p; mutable int n; };
static struct S3 {} s3;
extern "C" struct S4 { int x; };
template<class T> struct P {};
template<class T> struct P<const T*> { static const bool v = true; };
static union { int u1; };
struct Q { static struct N {} n; };
void f1() { switch (1) { case 2: break; } } // error
void f2() { switch (2) { case 2: break; } }
void f3() { switch (1) { case 2: break; default: break; } }
void f4() { switch (1L) { case 1: break; } }
void f5() { switch ((char)-1) { case -1: break; } }
void f6() { switch (1) { case 0 ... 2: break; } }
void f7(int i) { switch (i) { case 2: break; } }
struct D { ~D() __attribute__((noreturn)); };
struct B1 : D {};
struct H { D d[2]; };
__attribute__((noreturn)) void g1() { B1 b; }
__attribute__((noreturn)) void g2() { const D &r = D(); }
__attribute__((noreturn)) void g3() { H h; }
struct K { K(const K&); };
extern "C" { static K k1(); }
