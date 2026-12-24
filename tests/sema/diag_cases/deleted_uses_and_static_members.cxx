struct R { int& r; };
struct K { const int k; };
struct D { D() = delete; };
struct X { ~X() = delete; };
struct B : R {};
void f() {
  R r;  // error
  K k;  // error
  D d;  // error
  X x;  // error
  B b;  // error
}
R gr;  // error
int q;
void g() { R r{q}; K k{1}; R a[1] = {{q}}; X* p = new X; }
struct S { int a; static int g() { return a; } };  // error
struct U {
  int a;
  static void g() { a = 1; }  // error
  static int h() { int U::*p = &U::a; decltype(a) x = sizeof(a); U u{}; u.a = 1; return u.a; }
  int i() { return a + U::a; }
};
