// A constant is not made with a reinterpret_cast, however the cast is written, [expr.const]/5.
int g;
struct B {}; struct D : B {}; D d;
void f();
constexpr void* handle = (void*)-1;                             // error
constexpr int* address = (int*)0x1000;                          // error
constexpr int* named = reinterpret_cast<int*>(16);              // error
constexpr long long number = (long long)&g;                     // error
constexpr char byte = *(char*)&g;                               // error
struct T { static constexpr void* one = (void*)1; };            // error
constexpr bool set = reinterpret_cast<char*>(&g) != nullptr;    // error
static_assert((long long)&g != 0);                              // error
constexpr void* fn = (void*)&f;
constexpr int* none = (int*)0;
constexpr B* up = (B*)&d;
constexpr const int* constant = (const int*)&g;
constexpr int* writable = (int*)constant;
constexpr void* any = (void*)&g;
constexpr char letter = (char)65;
constexpr bool there = (bool)&g;
constexpr long long size = sizeof((long long)&g);
template <class U> struct Later { static constexpr U value = (U)-1; };
