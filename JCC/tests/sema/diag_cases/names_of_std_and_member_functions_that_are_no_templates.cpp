// "using namespace std;" may come before anything declares std, a namespace in it may not; and "f<int>(x)" beside a member function f that is no
// template finds only what the namespaces of the arguments have.
using namespace std;
using namespace std::literals_of_ours;  // error
namespace a {
struct C1 { int v; };
template <class T> int f(C1&) { return 1; }
}
struct B { int f(int); int g(int); };
template <class T> int g(a::C1&) { return 9; }
a::C1 c1;
struct Z0 : B { int go() { return f<int>(c1); } };
struct Z1 : B { int go() { return f(c1); } };  // error
struct Z2 : B { int go() { return g<int>(c1); } };  // error
struct Z3 : B { int go() { return f<int>(1); } };  // error
