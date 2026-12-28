// "__declspec(dllexport)", "dllimport" and "thread" where the declaration cannot have them.
void f1() { __declspec(dllexport) int x; }  // error
void f2() { __declspec(thread) int x; }  // error
__declspec(dllexport) static int bad3;  // error
__declspec(dllimport) int bad4 = 1;  // error

__declspec(dllexport) void ok1() {}
__declspec(dllexport) int ok2 = 1;
__declspec(dllimport) extern int ok3;
__declspec(dllimport) void ok4();
__declspec(dllimport) inline void ok5() {}
void ok6() { extern __declspec(dllimport) int y; __declspec(dllimport) void g(); static __declspec(thread) int z; extern __declspec(thread) int w; }
struct __declspec(dllexport) S { static const int k = 1; void f() {} static int m; }; int S::m = 1;
class Foo; void ok7() { class __declspec(dllimport) Foo* p; (void)p; }
__declspec(thread) int ok8; static __declspec(thread) int ok9;
extern "C" __declspec(dllexport) const int ok10 = 1;
alignas(16) int ok11; alignas(0) int ok12; __declspec(align(64)) int ok13;
void ok14() { __declspec(dllimport) int a; __declspec(dllimport) int b, c; }  // (a DLL's: extern, though nothing says so)
void f3() { __declspec(dllimport) int x = 1; }  // error
void f4() { static __declspec(dllimport) int x; }  // error
// (Of a class named in the declaration, not of what is declared.)
class __declspec(dllimport) Far* ok15() { return nullptr; }
struct Has { static class __declspec(dllimport) Far* p; }; Far* Has::p = nullptr;
void ok16() { struct __declspec(dllimport) Far2* p = nullptr; (void)p; }
// (A constexpr member is inline: this only declares it again.)
struct __declspec(dllimport) Imported { static constexpr int k = 1; static int m; }; constexpr int Imported::k;
int Imported::m = 1;  // error
