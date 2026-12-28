enum E { r };
void g() { (void)&r; }                                           // error
namespace N {
enum F { s };
F* operator&(F);
}
void h() { (void)&N::s; (void)&(N::s); }
enum G { t };
struct S {};
S* operator&(S);
void i() { (void)&t; }                                           // error
