// An anonymous union is "static" at namespace scope and not "static" in a class.
union { int a; }; // error
namespace N { union { int b; }; } // error
extern "C" { union { int c; }; } // error
struct A { static union { int d; }; }; // error
static union { int e; };
namespace { static union { int f; }; }
struct G { union { int g; }; static union U { int h; } u; };
void h() { union { int i; }; static union { int j; }; }
union K { int k; } k;
