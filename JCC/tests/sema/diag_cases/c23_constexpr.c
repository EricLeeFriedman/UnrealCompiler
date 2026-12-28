// predefines: #define __STDC_VERSION__ 202311L
// C23's "constexpr": for objects alone, and for values their types hold exactly.
constexpr void f0() {}                              // error
constexpr struct S1 { int f; };                     // error
constexpr union U1;                                 // error
constexpr enum E1 { A = 1 };                        // error
constexpr;                                          // error
constexpr auto text = "text";                       // error
constexpr thread_local int of_thread = 1;           // error
constexpr unsigned int minus_one = -1;              // error
constexpr unsigned char bytes[] = { "\xFF", };      // error
constexpr unsigned char more[] = { -1, 0, };        // error
constexpr signed short too_big = 100000;            // error
constexpr float third = 1.0 / 3.0;                  // error
constexpr unsigned short list[] = { 3000, 300000 }; // error
struct pair { int x, y; };
constexpr struct pair p = { .x = 1, .y = 0xffffffffu }; // error
int object;
constexpr int* address = &object;                   // error
constexpr int* one = 1;                             // error

constexpr unsigned int all = -1U;
constexpr double onethird = 1.0 / 3.0;
constexpr char plain[] = { "\xFF", };
constexpr char signed_bytes[] = { -1, 0, };
constexpr unsigned char ascii[] = "abc\n\0\x7f\177\\x80";
constexpr float whole = 432000000;
constexpr float thirds = 1.0f / 3.0f;
constexpr signed char least = -128;
constexpr long long lowest = -9223372036854775807ll - 1;
constexpr int* null = nullptr;
constexpr int* zero = (void*)0;
constexpr void* empty = {};
struct two { int a[2]; unsigned char u; };
constexpr struct two flat = { 1, 2, 3 };
constexpr struct two nested = { { 1, 2 }, 255 };
constexpr bool set = 1;
constexpr bool five = 5;                             // error
void block(void) {
    constexpr struct two* none = nullptr;
    for (constexpr int i = 0; i < 0;) {}
}
