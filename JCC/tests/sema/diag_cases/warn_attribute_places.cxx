// flags: -Werror -Wignored-attributes
// An attribute on a declaration of a kind it does nothing for (clang 20 says each of these).
extern char t1[] __attribute__((retain));  // error
int dw __attribute__((weak_import));  // error
int dw2 __attribute__((weak_import)) = 13;  // error
static int u1 __attribute((uninitialized));  // error
extern int u2 __attribute((uninitialized));  // error
int u3 __attribute((uninitialized));  // error
void u4() __attribute((uninitialized));  // error
void u5(int a __attribute((uninitialized)));  // error
struct S { int m __attribute((uninitialized)); };  // error
__attribute__((maybe_undef)) int i();  // error
int __attribute__((maybe_undef)) a;  // error
void __attribute__((trivial_abi)) foo();  // error
int __attribute__((trivial_abi)) tv;  // error
[[gnu::pure]] void p1();  // error
[[gnu::const]] void p2();  // error
__attribute__((pure)) void p3();  // error
int baz() __attribute__((always_inline)) __attribute__((optnone));  // error
int quz() __attribute__((optnone)) __attribute__((always_inline));  // error
int q2() __attribute__((optnone)) __attribute__((minsize));  // error
[[clang::always_inline]] int ai = 1;  // error
[[clang::noinline]] int ni = 1;  // error
__attribute__((visibility("hidden"))) struct B1;  // error
__attribute__((aligned)) union B2;  // error
int decl_ann __attribute__((noreturn));  // error
struct N { int f __attribute__((noreturn)); };  // error
__declspec(noreturn) int nr;  // error
__declspec(noinline) int ni3;  // error
int fo __attribute__((format(printf,1,2)));  // error
__attribute__((always_inline)) int ai2;  // error
__attribute__((hot)) int h2;  // error
__attribute__((malloc)) void mm();  // error
__attribute__((warn_unused_result)) void wur();  // error
[[nodiscard]] void nd();  // error
__attribute__((packed)) int pk;  // error
// None here.
extern int g1 __attribute__((weak_import));
void __attribute__((weak_import)) g2(void) {}
extern char t2[] __attribute__((retain)) = "x";
void g3() { int x __attribute__((uninitialized)); (void)x; }
void g4(int a __attribute__((maybe_undef)));
__attribute__((pure)) int g5();
int (*g6)() __attribute__((noreturn));
__attribute__((always_inline)) inline void g7() {}
struct __attribute__((packed)) P { int a; } pp;
struct Q { int f __attribute__((packed)); };
