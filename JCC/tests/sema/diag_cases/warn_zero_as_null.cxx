// flags: -Werror -Wzero-as-null-pointer-constant
// A literal 0 where a pointer is wanted (clang 20 says each of these, and one for a struct listed with 0).
#define NULL 0
struct S { int* p = 0; S() : p(0) {} }; // error
void f(int*);
int* g() { return 0; } // error
void h(int* p, bool b) {
  if (p == 0) {} // error
  if (0 != p) {} // error
  p = 0; // error
  f(0); // error
  int* q = 0; // error
  int* r = nullptr;
  int* s = {0}; // error
  int* t = NULL; // error
  int* u = 0L; // error
  void (*fp)() = 0; // error
  int S::* m = 0; // error
  p = b ? p : 0; // error
  p = (int*)0; // error
  int x = 0;
  (void)static_cast<int*>(0); // error
}
