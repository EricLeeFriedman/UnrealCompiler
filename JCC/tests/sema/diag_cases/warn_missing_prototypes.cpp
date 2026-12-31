// flags: -Werror -Wmissing-prototypes
void declared();
void declared() {}
void lone() {}  // error
void overloaded(int);
void overloaded(long) {}  // error
static void mine() {}
inline void in_line() {}
constexpr int constant() { return 1; }
namespace { void hidden() {} struct Anon {}; }
void takes(Anon) {}
namespace N { void in_named() {} }  // error
template <class T> struct Box {};
void takes_pointer(Anon*) {}
void takes_box(const Box<Anon>&) {}
Anon gives() { return {}; }
void takes_other(Box<int>*) {}  // error
namespace N { inline namespace I { void inner(); } }
void N::inner() {}
struct S { void member(); friend void pal() {} };
void S::member() {}
template <class T> void made(T) {}
template <> void made<int>(int) {}
void deleted() = delete;
static void later();
void later() {}
int main() { return 0; }
#pragma clang diagnostic ignored "-Wmissing-prototypes"
void quiet() {}
