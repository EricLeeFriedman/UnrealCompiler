// An extern "C" function declared in two namespaces is one function: a call is not ambiguous.
extern "C" int f2();
namespace N { extern "C" int f2(); }
using namespace N;
int i = f2();
namespace M { extern "C" void f1(); }
using M::f1;
extern "C" void f1();
void g() { f1(); }
