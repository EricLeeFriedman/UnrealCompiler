// predefines: #define _MSVC_LANG 201703L
// (Before C++20 clang-cl reads a template's body only for an instance.)
struct C { C(int); };
struct K { C i; };
struct P { private: int hidden; };
int* g;
template <class T> void f(P& p) { K k; g = 1.5; p.hidden = 2; }
template <class T> void used(T) { g = 1.5; }  // error
void z() { used(1); }
template <class T> struct Held {
    void never() { g = 1.5; }
    void asked() { g = 1.5; }  // error
    friend void beside(Held*) { g = 1.5; }
};
void y(Held<int>& h) { h.asked(); }
template <class T> constexpr int at_once() { g = 1.5; return 1; }  // error
template <class T> auto deduced() { g = 1.5; }  // error
struct Plain { template <class T> void m() { undeclared_name; } void n() { g = 1.5; } };  // error
