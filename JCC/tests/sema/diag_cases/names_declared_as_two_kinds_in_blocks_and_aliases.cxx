// A variable and a type alias of one name in a block, and a namespace alias that would name something else.
namespace N {}
namespace A {}
namespace C {}
namespace C = N;                        // error
namespace B = N;
namespace B = N;
namespace B = A;                        // error
namespace K = N;
namespace M = N;
namespace M = K;
void f() { int x; using x = int; }      // error
void g() { using y = int; int y; }      // error
void h() { typedef int z; int z; }      // error
void i() { int w; { using w = int; } }
void j() { typedef int t; typedef int t; int u; }
struct S { int m; };
void k() { typedef struct V { int a; } V; V v; }
