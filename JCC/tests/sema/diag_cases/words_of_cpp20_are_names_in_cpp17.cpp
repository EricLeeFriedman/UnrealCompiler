// predefines: #define _MSVC_LANG 201703L
// (C++20's words are names before it, and a template's body is read only for an instance: nothing here is an error.)
int concept;
int requires;
int consteval;
int constinit;
int co_await;
int co_yield;
int co_return;
int f() { return concept + requires + consteval + constinit + co_await + co_yield + co_return; }
typedef char char8_t;  // a name too, whatever follows it (EABase declares it so)
template <class T> struct Of;
template <> struct Of<char> { static const int one = 1; };
int use(char8_t c) { char8_t x = c; return x + Of<char8_t>::one + sizeof(char8_t); }
namespace std {}
template <class T> void g() { std::nothing_of_this_name(); }
