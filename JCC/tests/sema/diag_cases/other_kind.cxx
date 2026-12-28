// One name declared as two kinds of thing in one scope, a member named as its class, and an alias declared as another type.
struct C0 { using C0 = int; };  // error
struct C1 { static int C1; };  // error
enum class E0; enum E0 : int;  // error
struct S0 {}; union S0;  // error
struct S1; enum S1 { a1 };  // error
namespace A0 {} class A0;  // error
namespace N0 {} int B0; namespace B0 = N0;  // error
int z0; void z0();  // error
using U0 = int; using U0 = float;  // error
typedef int U1; using U1 = char;  // error

namespace valid {
struct stat_t {}; int stat_t(int);
struct S; class S; struct S {};
union U; union U { int a; };
enum class E : int; enum class E : int { a };
namespace N { int x; } namespace N { int y; } namespace M = N; namespace M = N;
typedef struct T {} T; typedef T T; using T2 = T; using T2 = T;
typedef int I; using I = int;
int f(); int f(int);
extern int g; int g = 0;
struct A { int A; };
struct B { struct Inner {}; using Base = B; B(); typedef B Self; };
struct stat; int stat(const char*, struct stat*);
namespace Q { enum class Color; } enum class Q::Color { r };
struct O { enum { O1 }; union { int u1; float u2; }; };
}
