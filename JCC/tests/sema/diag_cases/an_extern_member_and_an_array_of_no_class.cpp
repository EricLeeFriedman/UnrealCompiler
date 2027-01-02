// "extern" on a member function, and a subscript of an array of a class that is never defined.
struct A {
    extern void f();  // error
    friend void g();
};
extern "C" struct B b[1];
void h() { b[0]; }  // error
// An anonymous union's members are names of the namespace or block around it, and a using-declaration that brings several
// functions clashes with any of them.
int v1;
static union { int v1; };  // error
static union { int v2; };
extern int v2;  // error
void f2() { union { int v4; }; int v4; }  // error
static union { int w; };
namespace E { void g(int); void g(char); }
void g(int);
using E::g;  // error
