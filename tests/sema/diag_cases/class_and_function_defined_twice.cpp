// A class defined twice in one scope, and a function of a namespace defined twice with one type,
// are wrong. Declarations, overloads, other scopes and reopened namespaces with new names are fine.
struct Once { int a; };
struct Fwd;
struct Fwd { int b; };
struct Fwd;
namespace N { struct Inner { int c; }; }
namespace N { struct Other { int d; }; }
struct Twice { int e; };
struct Twice { int f; };            // error
union Same { int g; };
union Same { int h; };              // error

void f(int);
void f(int) {}
void f(double) {}
void f(char) {}
int g() { return 1; }
int g() { return 2; }               // error
namespace M {
void f(int) {}
}
void h(int);
void h(int);
inline void i() {}
void k(int* p) { (void) p; }
void k(const int* p) { (void) p; }
void k(int& p) { (void) p; }
void k(int& p, ...) { (void) p; }
void k(int p) { (void) p; }
void k(int p) { (void) p; }         // error
struct Members {
    void m() {}
    void m() const {}
    void m() volatile {}
    void n();
};
void Members::n() {}
template <class T> void t() {}
template <class T> void t() {}  // error
