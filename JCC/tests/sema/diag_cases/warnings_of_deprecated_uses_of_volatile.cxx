// flags: -Wdeprecated-volatile
// What C++20 deprecates of "volatile": "++" and "--", the value of an assignment, parameters and results.
struct S { volatile int m; };
struct P { int m; };
void param(volatile int v);                  // error
void param_ok(volatile int* v, const volatile S& s);
volatile int result();                       // error
volatile int* result_ok();
void take(volatile int);                     // error
void change(volatile int* at, S s, volatile P whole, int plain) {                 // error
    volatile int x = 0;
    x++;                                     // error
    ++x;                                     // error
    x--;                                     // error
    x += 1;
    x <<= 2;
    x |= 1;
    x &= 1;
    x ^= 1;
    x = 2;
    plain = x = 3;                           // error
    int y = (x = 4);                         // error
    (*at)++;                                 // error
    s.m += 2;
    whole.m++;                               // error
    plain++;
    plain += x;
    at++;
    int* volatile p = nullptr;
    p++;                                     // error
    auto l = [&] { x++; };                   // error
}
template <class T> void templated(T v) { v++; }
void use() { templated<volatile int>(0); }
