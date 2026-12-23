// "[*]" is a bound only in a parameter of a function that is declared, not defined.
void declared(int a[*], int (*b)[*], void (*c)(int[*]));
struct S { void f(int a[*]) = delete; };
using F = void(int[*]);
void with_pointer(void (*c)(int a[*])) {}
void (*returns())(int a[*]) { return nullptr; }

int variable[*];  // error
using T = int[*];  // error
struct M { int a[*]; };  // error
unsigned long long size = sizeof(int[*]);  // error
void defined(int a[*]) {}  // error
struct D { void f(int (*a)[*]) {} };  // error
auto lambda = [](int a[*]) {};  // error
