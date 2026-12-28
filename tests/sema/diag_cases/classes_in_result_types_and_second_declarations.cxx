struct A {} fa();                                               // error
struct B { int x; } fb() { B b = {1}; return b; }               // error
int g(struct C { int a; } c);                                   // error
template <typename T> struct D {} fd() { return 0; }            // error
union U { int a; } fu();                                        // error
struct E { int a; } e;
struct F { struct G { int b; } g; } f;
void fe(struct E x);
struct E fe2();
typedef struct { int q; } R;
R fr(R r);
decltype([] { struct Q {}; return 1; }()) z;
void h() { extern void k(); extern void k(); }
void h2() { extern void m(); extern int m(); }                  // error
int main(int, char**);
int main(int, char**) { return 0; }
namespace N { int main(); int main(int); }
