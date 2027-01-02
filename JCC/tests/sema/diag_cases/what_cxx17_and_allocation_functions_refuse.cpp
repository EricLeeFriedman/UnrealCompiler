// "register" and "throw(T)" from C++17 on, "operator new" in a namespace or "static", a class defined in a result type.
typedef decltype(sizeof(0)) size_type;
struct E {};
void a() throw(E);  // error
typedef void f1(void) throw(int);  // error
void b() throw();
void c() throw(...);  // error
void d(register int x) { register int y = x; (void)y; }  // error
extern "C" void e(register int* p);  // error
void* operator new(size_type s, int* p);
namespace A { void* operator new(size_type s, int* p); }  // error
static void* operator new(size_type s, char* p);  // error
struct W {} (*pf)();  // error
struct V {} make();  // error
struct U {} u = {}, *pu;
struct X { static void* operator new(size_type); static void operator delete(void*); };
void* operator new[](size_type s, long* p);
void regs() { register int r asm("eax"); (void)r; register long q __asm__("ecx"); (void)q; }
