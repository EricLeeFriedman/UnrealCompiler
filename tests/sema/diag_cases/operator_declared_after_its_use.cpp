// An operator finds the operator functions declared before it, and a template's instance those
// its operands' namespaces declare before the instance is made.
struct A { int v; };
int before(A a) { return a + 1; }  // error
struct K { A a; int f() { return a + 1; } };  // error
template <class T> int instance(T t) { return t + 1; }
struct F { int v; int f() { return *this + 1; } friend int operator+(F, int) { return 2; } };
namespace N {
struct B { int v; };
int near(B b) { return b - 1; }  // error
int operator-(B b, int) { return b.v; }
int after(B b) { return b - 1; }
}
int operator+(A, int) { return 2; }
int after(A a) { return a + 1; }
int used = instance(A{1});
