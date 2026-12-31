// flags: -Wdeprecated-declarations
typedef int T __attribute__((deprecated));
[[deprecated]] typedef int T2;
using U [[deprecated("m")]] = int;
enum [[deprecated]] E { e1 };
struct W { typedef int Old [[deprecated]]; typedef int New; };
T t; // error
T2 t2; // error
U u; // error
E e; // error
enum E e2; // error
W::Old o; // error
W::New n;
void f(T, int); // error
T g(); // error
using A = U; // error
struct H { U m; int k; }; // error
[[deprecated]] void quiet() { T a; U b; E c; (void)a, (void)b, (void)c; }
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
T q;
#pragma clang diagnostic pop
struct Same { int T; T* U; } same; // error
struct Own { int T; const char* U; } own;
int named(int T, const char* U = nullptr);
struct [[deprecated]] Bad {};
void g2(struct Bad* p, int Bad); // error
void g3(Bad*, int (*Bad)(int)); // error
