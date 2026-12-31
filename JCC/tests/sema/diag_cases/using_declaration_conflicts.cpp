// A using-declaration and another declaration of the name in one scope.
namespace N {
int x;
struct S {};
void g(int);
int stat(int);
struct stat {};
}
namespace A {
int x;
using N::x;  // error
}
namespace B {
struct S {};
using N::S;  // error
}
namespace C {
using N::x;
using N::x;
void g(double);
using N::g;
}
namespace D {
int S;
using N::S;
}
void f() {
    int x = 0;
    using N::x;  // error
    static_cast<void>(x);
}
void h() {
    { int x = 1; static_cast<void>(x); }
    using N::x;
}
// What a using-declaration brings may be of this very scope, declared before and defined after.
struct Again;
enum Later : int;
namespace Brings { using ::Again; using ::Later; }
struct Again {};
enum Later : int { later };
using Brings::Again;
using Brings::Later;
