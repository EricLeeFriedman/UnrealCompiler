// flags: -Werror -Wtautological-compare -Wordered-compare-function-pointers -Winvalid-noreturn -Wreturn-type-c-linkage
struct NP { NP(); ~NP(); };  // plain-data-ok: the case is of a type with a constructor
struct Plain { int a; };
extern "C" NP mk();  // error
extern "C" Plain mk2();
extern "C" NP* mk3();
[[noreturn]] void die() {}  // error
[[noreturn]] void die2(int x) { if (x) throw 1; }  // error
[[noreturn]] void die3() { throw 1; }
[[noreturn]] void die4() { for (;;) {} }
[[noreturn]] void die5() { die3(); }
int v;
void fn();
bool a() { return &v == nullptr; }  // error
bool b() { return fn != nullptr; }  // error
bool c(int& r) { return &r == nullptr; }  // error
bool c2(int* r) { return r == nullptr; }
struct S {
    int arr[3];
    int* at;
    bool d() { return this == nullptr; }  // error
    bool e() { return arr == 0; }  // error
    bool f() { return at != nullptr; }
};
typedef void (*FP)();
bool f(FP x, FP y) { return x < y; }  // error
bool g(int* x, int* y) { return x < y; }
bool h(FP x, FP y) { return x == y && x != nullptr; }
[[noreturn]] void stop(int);
void stop() {}
struct Own { Own* operator&(); };
Own own;
bool i() { return &own == nullptr; }
template <class T> [[noreturn]] void never_used(T) {}
