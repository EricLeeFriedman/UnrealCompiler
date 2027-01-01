// predefines: #define _MSVC_LANG 201703L
// (Before C++20 clang-cl reads a template's body only for an instance.)
struct C { C(int); };
struct K { C i; };
struct P { private: int hidden; };
int* g;
template <class T> void f(P& p) { K k; p.hidden = 2; }
template <class T> void used(T) { g = 1.5; }  // error
void z() { used(1); }
