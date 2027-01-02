// More errors that clang's tests name and that were not reported, with their valid neighbours.
namespace deprecated_arguments {
__declspec(deprecated("warning", "fixit")) int c1;  // error
__declspec(deprecated("warning")) int c2;
__declspec(deprecated) int c3;
int c4 __attribute__((deprecated("a", "b")));
}
namespace pointer_to_member_of_temporary {
struct X {
  void a() const &;
  void b() const volatile &;
};
void t(X x) {
  (X{}.*&X::a)();
  (x.*&X::b)();
  (X{}.*&X::b)();  // error
}
}
struct P {
  static int foo(short);
  static int foo(float);
  void test();
};
void P::test() { int (P::*ptr)(int) = & &P::foo; }  // error
namespace atomic_of_overload {
void f() {
  void helper(int);
  void helper(char);
  __atomic_store_n(helper, 0, 0);  // error
  int x = 0;
  __atomic_store_n(&x, 0, 0);
}
}
namespace step_of_bool {
struct BoolRef { operator bool &(); };
struct Own { operator bool &(); Own &operator++(); Own operator++(int); };
struct Number { operator int &(); };
void f(BoolRef b, Own o, Number n) {
  b++;  // error
  ++b;  // error
  o++;
  ++o;
  n++;
}
}
namespace shadowed_capture {
void f() {
  int x = 0;
  auto a = [y = 0]<typename y>(y) { return 0; };  // error
  auto b = [x]<typename T>(T) { return x; };
  auto c = [d = x]<typename x>(x) { return d; };
}
}
struct Incomplete;
static_assert(!__is_bitwise_cloneable(Incomplete), "");  // error
namespace void_member {
struct S {};
void S::*bad = 0;  // error
void *S::*fine = 0;
void (S::*function)() = 0;
}
namespace packs {
template <class... T> void g(T... t) { auto q = [... y = t] { return sizeof...(y); }; }
void f() { auto q = [... x = 0] {}; }  // error
}
namespace lambda_array {
auto f = []<typename T>(T) -> int[] { return {}; };  // error
auto g = []<typename T>(T) -> int * { return nullptr; };
}
struct Access {
 public __attribute__((unavailable)):  // error
  int x;
 public __attribute__((annotate("x"))):
  int y;
};
namespace jumps_in_heads {
void f() {
  for (({ break; 1; });;) {}  // error
  switch (({ break; 1; })) {}  // error
  for (;;) { switch (({ break; 1; })) {} }
  int y = ({ for (;;) { int z = ({ break; 1; }); } 1; });
}
}
namespace block_parameter_names {
template <class T> void f() {
  void g(int a);
  int g(int b);  // error
}
}

// A reference or a pointer to an array of no bound is returned; a capture's value may name what a template parameter hides.
namespace near_two_valid {
extern int numbers[];
auto by_reference = []() -> int (&)[] { return numbers; };
auto by_pointer = []() -> int (*)[] { return &numbers; };
int bits() {
    int mask = 3, held = 1;
    auto masked = [both = mask & held]<class held>(held) { return both; };
    return masked(1);
}
}
// The brackets in a lambda's template parameters are not its captures.
void brackets(int kept) {
    auto a = []<int n, class T = int[n]>(T& t) { return n; };
    auto b = [kept]<int n, int (&r)[n]>() { return kept; };
    auto c = [kept]<int n, int (&r)[n], class kept>() { return 1; };  // error
    (void)a, (void)b, (void)c;
}
