// "__declspec(selectany)" on a name that other files cannot see.
__declspec(selectany) int a = 1;
namespace { __declspec(selectany) int c = 1; }  // error
__declspec(selectany) const int d = 1;  // error
extern __declspec(selectany) const int e = 1;
extern "C" __declspec(selectany) const int f = 1;
void g() { __declspec(selectany) int g = 0; (void)g; }  // error
static __declspec(selectany) int b = 1;  // error
namespace N { __declspec(selectany) int i = 1; __declspec(selectany) extern const int j = 1; }
extern const int m;
__declspec(selectany) const int m = 1;
struct Q { static const int q; };
__declspec(selectany) const int Q::q = 1;
__declspec(selectany) const char* s = "x";
__declspec(selectany) const char* const s2 = "x";  // error
