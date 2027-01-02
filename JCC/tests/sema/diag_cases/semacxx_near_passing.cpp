// Errors that clang's SemaCXX tests name and that were not reported, with their valid neighbours.
namespace types {
template <class T> struct X {};
X<decltype(0)> fine;
X<decltype(int)> bad;  // error
}
namespace defined_in_parameter {
template <class T> struct Base {};
template <class T, class D : Base<T> { int x; }> struct S {};  // error
template <class T, class D = Base<T>, template <class> class V = Base> struct Fine {};
}
namespace this_in_lambda {
decltype([]() -> decltype(this) { return nullptr; }) bad;  // error
struct C { auto f() { return [this]() -> decltype(this) { return this; }; } };
}
namespace auto_partial {
template <decltype(auto) a> struct S {};
template <decltype(auto) a> struct S<a> {};  // error
template <decltype(auto) a, int b> struct T {};
template <decltype(auto) a> struct T<a, 0> {};
template <auto a> struct U {};
template <auto *a> struct U<a> {};
}
typedef float float4 __attribute__((ext_vector_type(4)));
namespace const_vector {
struct O {
  float4 v;
  mutable float4 m;
  void f() const {
    v.x = 1;  // error
    v = v;    // error
    m.x = 1;
    m = v;
  }
  void g() { v.x = 1; v = v; v += m; v.xy = 2.0f; }
};
}
namespace block_result {
template <class T> void f() {
  extern void g(int);
  extern int g(int);  // error
}
template <class T> void h() {
  extern void k(int);
  extern int k(char);
  extern void k(int);
}
}
namespace array_condition {
void f() {
  int x[2] = {};
  if (auto [a, b] = x) {}  // error
  if (auto &[a, b] = x) {}
  switch (auto [a, b] = x; a) { default:; }
}
}
namespace explicit_object {
struct A { int h(int); int h(this A &, int); };  // error
struct B { int h() &; int h(this B &); };        // error
struct C { int h(int); int h(this C &, char); };
struct D { int h() &&; int h(this D &); };
struct E { int h() const; int h(this E &); };
struct F { int h(this F &); int h(this F &&); int h(this const F &); };
}
namespace jumps {
void f(int x) {
  if (({ break; 1; })) {}  // error
  if (({ continue; 1; })) {}  // error
  if (({ for (;;) break; 1; })) {}
  for (;;) { if (({ break; 1; })) {} }
}
}
namespace incomplete_arrow {
struct E;
struct F { F *operator->(); int x; };
void f(E &e, F &g) {
  e->x();  // error
  g->x = 1;
}
}
__attribute__((common)) int common_variable;  // error
__attribute__((unused)) int common;
int two_types = __builtin_types_compatible_p(int, const int);  // error
