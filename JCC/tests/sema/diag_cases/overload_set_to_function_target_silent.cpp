// A function name that several declarations share, taken for a pointer or a reference to a function
// of one type: the declaration of that type, whether or not noexcept is part of the types.
template <typename T> T f0(T) noexcept;
int f0(int) noexcept;
float f0(float) noexcept;
struct X {};
void operator*(X, int (&)(int));
void operator/(X, float (&)(float));
void use(X x) {
    x * f0;
    x * (f0);
    x / f0;
    x / (f0);
}

namespace Mixed {
  inline namespace A { void f() noexcept; }
  inline namespace B { void f(); }
  void (*p)() noexcept = &f;
}
