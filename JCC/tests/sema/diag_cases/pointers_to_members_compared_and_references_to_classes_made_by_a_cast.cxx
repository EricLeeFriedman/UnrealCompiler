// Pointers to members may differ in const and noexcept, and "R(x)" of a reference type reads an object as another.
struct S { void f() noexcept; void g(); int m; const int c = 0; };
struct D : S {};
struct T { int m; };
struct Made { Made(int); };
using Ref = const Made&;
using Moved = Made&&;
void compare(void (S::*q)(), void (S::*n)() noexcept, int S::*i, const int S::*c, int D::*d, int T::*t, int S::**pi, const int S::**pc) {
    (void)(q == &S::f);
    (void)(q == n);
    (void)(i == c);
    (void)(c == &S::m);
    (void)(d == c);
    (void)(pi == pc);
    (void)(i == t); // error
    (void)(q == i); // error
    (void)(i < c); // error
}
void read(int* p, int i, int* const* pp) {
    (void)Ref(p);
    (void)Moved(p);
    (void)Ref(i);
    (void)Ref(&i); // error
    (void)Made(p); // error
    (void)Ref(*pp);
}
