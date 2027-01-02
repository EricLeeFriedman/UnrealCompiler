char c;
int same;
void f() {
    extern int c; // error
    extern int same;
}
namespace N {
int in;
void g() { extern int in; }
void h() { extern char c; }
}
