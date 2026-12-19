extern int func();
namespace A { int func(int a); inline int func() { return 1; } inline int func2() { return 3; } }
int before() { return func(); }
using namespace A;
int after() { return func2() + ::func(); }
