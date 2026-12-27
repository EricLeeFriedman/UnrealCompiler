// flags: -Wuser-defined-literals -Wexplicit-specialization-storage-class
void operator "" p31(long double); // error
void operator ""_ok(long double);
void operator""q(unsigned long long); // error
template <class T> void f() {}
template <> static void f<int>() {} // error
template <class T> constexpr int x = 0;
template <> static constexpr int x<void> = 1; // error
struct S { template <class T> static int y; };
template <> int S::y<int> = 0;
static void g();
#define LIT void operator "" zz(long double)
LIT; // error
