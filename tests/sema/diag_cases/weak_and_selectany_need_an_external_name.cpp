static int a __attribute__((weak)) = 0; // error
static void b() __attribute__((weak)); // error
__declspec(selectany) void c() {} // error
static __declspec(selectany) int d = 1; // error
extern const __declspec(selectany) int e = 1;
__declspec(selectany) int f = 2;
struct G { static __attribute__((weak)) void h(); static const __declspec(selectany) int i; };
extern int j __attribute__((weak));
