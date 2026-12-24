// What is wrong with statements whatever their expressions do.
struct S { S(); S(int); S(const S&); ~S(); int a; };
void nothing();
void returns_a_value(int x) {
  if (x) return 1;  // error
  for (;;) { return S(); }  // error
  return nothing();
}
struct R { R() { return 1; }  // error
           ~R() { return; } };
auto deduced() { return 1; }
void lambda_in_it() { auto l = [] { return 1; }; }
void discarded() { return (void)1; }

enum E { e1, e2, e3 = 1 };
enum class F { f1, f2 };
void labels(int x, E e, F f, char c, unsigned long long u) {
  const int k = 3;
  int v = 3;
  switch (x) {
    case 1:
    case 2: break;
    case k: break;
    case 1 + 1: break;  // error
    case 3: break;  // error
    case -1: switch (c) { case 1: case 2: break; case 'a': case 'a' + 0: ; }  // error
    case v: break;  // error
    case x: break;  // error
  }
  switch (e) { case e1: case e2: case e3: ; }  // error
  switch (f) { case F::f1: case F::f2: ; }
  switch (f) { case F::f1: case F::f1: ; }  // error
  switch (u) { case ~0ull: case 0: case 0xFFFFFFFFull: ; }
  switch (1.0) { default: ; }  // error
  switch (&x) { default: ; }  // error
  switch (int y = x; y) { case 1: ; }
  switch (int y = x) { case 1: ; }
}
template <int A, int B, class T> void labels_of_a_template(T t) {
  switch (t) { case A: case B: ; }
}
template void labels_of_a_template<1, 2>(int);

void past_a_variable(int x) {
  switch (x) {
    int before;
    case 1: int y = 2; break;
    case 2: break;  // error
    default: ;  // error
  }
  switch (x) {
    case 1: { int y = 2; S s; } break;
    case 2: int n; n = 1; break;
    case 3: static int z = 1; break;
    case 4: S s;
  }
  switch (x) {
    case 1: S s; break;
    case 2: ;  // error
  }
  switch (x) {
    case 1:
      for (int i = 0; i < 2; ++i) {
        case 2: ;  // error
      }
  }
  switch (x) {
    case 0: do { case 1: x--; } while (x);
    case 5: if (x) { int in = 1; switch (in) { case 1: ; } }
    case 6: break;
  }
  switch (x) {
    case 1: int y = 2; switch (y) { case 1: ; }
  }
}

void handlers() {
  try { nothing(); } catch (int) {} catch (...) {}
  try { nothing(); } catch (...) {} catch (int) {}  // error
}

const int no_value;  // error
const int a_value = 1, another;  // error
extern const int elsewhere;
const S made_by_itself;
struct Plain { int a; };
struct Given { int a = 1; };
const Plain plain;  // error
const Given given;
const Given many_given[2];
const int numbers[2];  // error
int* const pointer;  // error
const int* to_const;
struct Statics { static const int in_class = 1; static const int out; static const S s; };
const int Statics::in_class;
const int Statics::out = 2;
const S Statics::s;
void locals(const int parameter, int (&array)[2]) {
  const int x;  // error
  static const int y;  // error
  const auto [a, b] = array;
  for (const int v : array) ;
  for (const int i = 0; i;) ;
  try {} catch (const int) {} 
  extern const int elsewhere;
  constexpr Given g;
}
template <class T> void in_a_template() { const T t; }

struct Parts {
  const int c;
  int& r;
  const Given g;
  const S s;
  const int d = 1;
  int n;
  Parts() : r(n) {}  // error
  Parts(int) : c(1) {}  // error
  Parts(int, int) : c(1), r(n) {}
  Parts(int, int, int) : Parts() {}
  Parts(const Parts&) = default;
};
union Either { const int a; int b; Either() {} };
struct Bases : S { const int c; Bases() : S(1) {}  // error
};

struct Needs { Needs(int); };
struct Own { Needs n; Own() {} };  // error
struct Own2 { Needs n, m; Own2() : n(1) {} };  // error
struct Own3 : Needs { Own3() {} };  // error
struct Own4 : Needs { int a; Own4() : a(1) {} };  // error
struct Own5 : Needs { Needs n = 1; Needs none[0]; Own5() : Needs(1) {} Own5(int) : Own5() {} };
struct Own6 : virtual Needs { Own6(); };
Own6::Own6() {}  // error
struct NoDefault { NoDefault() = delete; };
struct Own7 { NoDefault n; Own7() {} };  // error
struct Defaults { Defaults(int = 1); template <class... T> Defaults(T...); };
struct Own8 : Defaults { Defaults d; Own8() {} };
struct Own9 { using Self = Own9; const int c; Own9(int) : c(1) {} Own9() : Self(1) {} };

extern "C" const int declared_only;
extern "C" int const declared_and_given = 0;
struct UnnamedBits { int : 8; int i = 42; };
const UnnamedBits unnamed_bits;

struct FromNumber { FromNumber(int); };
struct Abstract : virtual FromNumber { Abstract() {} virtual void f() = 0; };
struct Whole : virtual FromNumber { Whole() {} };  // error
