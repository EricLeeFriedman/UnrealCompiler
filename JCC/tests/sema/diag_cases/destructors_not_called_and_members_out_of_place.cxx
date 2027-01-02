// A destructor named without a call, and a namespace's class defined inside a function. (A parse error: sema says nothing.)
struct Q { ~Q(); };
typedef int I;
void a(Q* p) {
    Q().~Q;  // error
    p->~Q;  // error
    (int().I::~I, 3);  // error
    p->~Q();
    int().~I();
}
namespace N { struct C; }
int f() {
    struct N::C { C() {} };  // error
    struct N::C* p = 0;
    struct L { struct M; };
    struct L::M {};
    return p != 0;
}
