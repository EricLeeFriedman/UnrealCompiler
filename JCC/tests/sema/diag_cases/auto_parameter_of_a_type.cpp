// predefines: #define _MSVC_LANG 202002L
typedef void (*f)(auto); // error
template<class T> struct S { static constexpr int value = 0; };
constexpr auto x = S<void(*)(auto)>::value; // error
template<class T> void foo(T);
template<> void foo(auto); // error
void g(auto);
struct A { A(auto) {} void m(auto); };
auto l = [](auto a) { return a; };
void h() { auto v = [](auto (*p)(int)) {}; }
