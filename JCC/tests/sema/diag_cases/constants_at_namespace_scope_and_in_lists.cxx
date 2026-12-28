// flags: -Wconstant-conversion -Wbitfield-constant-conversion -Wliteral-conversion
typedef unsigned char uint8;
uint8 g1 = 300; // error
static uint8 g2 = 300; // error
const uint8 g3 = 300; // error
namespace N { uint8 g4 = 300; } // error
int gd = 3.5; // error
uint8 g6 = true ? 300 : 1; // error
uint8 ok = 255;
enum Old { O1 = 300 };
uint8 g5 = O1; // error
struct A { unsigned a : 1; unsigned : 2; unsigned g : 5; };
A a1 = {1, 32}; // error
A a2 = {1, 31};
struct S4 { int a : 4; };
void f3() { S4 x = {32}; (void)x; } // error
struct S5 { int a : 4; };
void f4() { S5 x = {32}; (void)x; } // error
struct Bas : A { unsigned q : 2; };
Bas bs = {{1, 1}, 4}; // error
Bas bt = {{3, 1}, 1}; // error
template <class T> void never() { uint8 a = 300; } // error
template <class T> void fine(T t) { uint8 a = 3; int b = -1; uint8 c = sizeof(T); }
