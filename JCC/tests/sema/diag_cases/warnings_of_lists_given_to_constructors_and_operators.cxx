// flags: -Wmissing-field-initializers
struct S { int a; int b; };
struct C { C(S); void m(S); C& operator=(S); C& operator+=(S); int operator[](S); };
template <class T> void t(T x) { S s{1}; } // error
void use(C c, C* pc) {
  t(1);
  C x({1}); // error
  C y{{1}}; // error
  C z = C({1}); // error
  C w = {{1}}; // error
  c = {1}; // error
  c += {1}; // error
  c[{1}]; // error
  new C({1}); // error
  new S{1}; // error
  void (*fp)(S) = nullptr;
  fp({1}); // error
  C full{{1, 2}};
  c = {1, 2};
}
struct B { B(S); };
struct D : B { D() : B({1}) {} }; // error
struct A : S { A() : S{1} {} }; // error
struct M { S m; M() : m{1} {} // error
    M(int) : m({1}) {} // error
    M(char) : m{1, 2} {} };
