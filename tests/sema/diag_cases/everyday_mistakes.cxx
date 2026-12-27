// Names declared nowhere or left without their namespace, a variable declared twice in a block, and private members
// named in "sizeof".
int Early = ReadEarly();  // error
template <class T> void g(T) {} int x = Zzz(1);  // error
namespace H { int Scaled(int); }
void f1() { int x = Scaled(7); }  // error
void f2() { int Map[1]{2}; int Map[1]{2}; }  // error
template <class T> void f3() { int t = 0; int t = 0; }  // error
class C { int Builder; };
int f4() { C c{}; return sizeof(c.Builder); }  // error

namespace valid {
int ReadLater();
int Late = ReadLater();
template <class T> void g(T x) { for (T i = x; i; ) { break; } for (T i = x; i; ) { break; } { T i; } }
template <class T> void h() { if constexpr (sizeof(T) > 1) { int a; (void)a; } else { int a; (void)a; } extern int q; extern int q; }
class C { public: int Builder; };
int f() { C c{}; return sizeof(c.Builder); }
}
