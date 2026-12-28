using ::nope;                                                    // error
int a;
using ::a;
inline namespace v { int q; }
using ::q;
extern "C" { int c(); }
namespace N { using ::c; }
using ::size_t;
namespace M { using ::va_list; }                                 // error
struct I;
bool b1 = __is_constructible(I);                                 // error
bool b2 = __is_trivially_copyable(I);                            // error
void f() { bool b = __is_empty(I); }                             // error
bool b3 = __is_trivially_copyable(I*);
bool b4 = __is_constructible(int, I*);
bool b5 = __is_class(I);
bool b6 = __is_same(I, I);
template <class T> struct W {};
bool b7 = __is_empty(W<char>);
