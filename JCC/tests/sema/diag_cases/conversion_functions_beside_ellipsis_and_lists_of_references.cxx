// Two conversion functions of one object, or a constructor of two that take a list, with their valid neighbours.
namespace e1 {
struct A6 { A6(...); }; struct H6 { operator const A6&(); explicit operator A6&(); };
void t(H6 h) { A6 a(h); }  // error
}
namespace e2 {
struct A6 { A6(...); }; struct H6 { operator const A6&(); explicit operator A6&(); };
void t(H6 h) { A6 a{h}; }  // error
}
namespace e3 {
struct A6 { A6(...); }; struct H6 { operator A6&(); explicit operator const A6&(); };
void t(H6 h) { A6 a(h); }  // error
}
namespace v4 {
struct A2 { template <class T> A2(T&&, T&); }; int i;
A2 t() { return A2({1, i}); }
}
namespace v5 {
struct A2 { template <class T> A2(T&&, T&); }; int i; void f(A2);
void t() { f({1, i}); }
}
namespace v6 {
struct A2 { template <class T> A2(T&&, T&); }; int i; void f(A2&&);
void t() { f({1, i}); }
}
namespace v7 {
struct A2 { template <class T> A2(T, T&); }; int i; void f(A2&&);
void t() { f({1, i}); }
}
namespace v8 {
struct A2 { A2(int&&, int&); }; int i; void f(A2&&);
void t() { f({1, i}); }
}
