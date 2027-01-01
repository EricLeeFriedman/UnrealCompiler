// predefines: #define _MSVC_LANG 202400L
[[nodiscard(1)]] int f8();  // error
[[nodiscard("why")]] int f9();
void f10(int x) { [[assume(x, 2)]]; }  // error
static_assert(true, L"wide");  // error
static_assert(true, "plain");
#ifdef NOT_THERE
#elifdef // error
#endif
