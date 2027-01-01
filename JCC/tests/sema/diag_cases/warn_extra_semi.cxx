// flags: -Werror -Wextra-semi -Wextra-semi-stmt
// ";" that ends nothing (clang 20 says each of these).
struct S { int x; void f() {}; ; int g(); ; }; // error
; // error
namespace N { void h() {}; }; // error
void f() { ; int a = 0;; a++;; } // error
void f2() { for (;;) ; if (1) ; while (0) ; }
#define M() ;
void f3() { M(); } // error
struct T { int x;; }; // error
extern "C" {}; // error
template<class X> struct U { void f() {}; }; // error
#define NOTHING
#define LOG(x)
void f4() { NOTHING; LOG(1); int a; /* c */ LOG(2) ; }
void f5() { int a; /* c */ ; } // error
