// "v::" names the class or enum v also where a variable or function v hides it, [basic.lookup.qual]/1.
void One(int);
struct One { ~One(); void f(); };
One::~One() {}
void One::f() {}
void One::g() {}  // error
int v;
struct v { static int a; int m(); struct in { void z(); }; };
int v::a = 1;
int v::b = 1;  // error
int v::m() { return a; }
void v::in::z() {}
int e;
enum e { first };
int from_enum = e::first;
namespace n { int q; struct q { void f(); }; void u(); struct u { static int w; }; }
void n::q::f() {}
void n::q::g() {}  // error
using n::u;
int u::w = 3;
