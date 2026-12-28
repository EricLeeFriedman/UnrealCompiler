// A variable of a namespace defined twice with one type is an error in C++.
int i;
int i;  // error

extern int j;
int j;
int k;
extern int k;
extern int m;
extern int m;

int l = 1;
int l = 2;  // error

namespace N { int a; }
namespace N { int a; }  // error

static int s1;
static int s1;  // error

int different;
long different2;
void f() { int local; { int local; } }
struct S { static int member; };
int S::member = 1;
template <class T> T tpl = T();
