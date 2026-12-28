// A type only another class declares, with specifiers before it, and in another class.
struct S { using u = int; u ok(); static u many; typedef u other; };
const u f1();                                             // error
static u f2();                                            // error
extern "C" u f3();                                        // error
constexpr u f4() { return 1; }                            // error
[[nodiscard]] u f5();                                     // error
__declspec(noinline) u f6();                              // error
typedef const u t1;                                       // error
static u* f7();                                           // error
namespace N { u f8(); }                                   // error
struct D { u f(); };                                      // error
struct E { typedef u t; };                                // error
struct B {};
struct F : B { u f(); };
struct G : S { u f(); static u g; };
S::u S::many = 1;
void h() { using v = int; static v x; v g(); }
