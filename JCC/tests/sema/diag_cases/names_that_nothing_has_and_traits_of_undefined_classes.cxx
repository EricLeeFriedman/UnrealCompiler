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
bool b8 = __is_constructible(I[]) && __is_destructible(I[]) && __is_empty(I[]) && __is_final(I[]) && __is_aggregate(I[]);
bool b9 = __is_trivially_copyable(I[]);                          // error
bool b10 = __is_standard_layout(I[]);                            // error
union U;
bool b11 = __is_empty(U) || __is_polymorphic(U) || __is_abstract(U);
bool b12 = __is_final(U);                                        // error
struct Declared_only;
bool array_is_known = __is_aggregate(Declared_only);  // error
static_assert(__is_aggregate(Declared_only[2]) && !__is_empty(Declared_only[2]) && !__is_final(Declared_only[2]));
