// An integer literal that 64 bits do not hold, in any base: not a floating one, and not one a raw literal operator takes.
unsigned long long a = 99999999999999999999;              // error
unsigned long long b = 0x1ffffffffffffffff;               // error
unsigned long long c = 02000000000000000000000;           // error
void f() { auto d = 99999999999999999999u; }              // error
unsigned long long g = 18446744073709551615u;
unsigned long long h = 01777777777777777777777;
double i = 99999999999999999999.0;
double j = 0x1ffffffffffffffffp0;
int operator""_r(const char*);
int k = 0x1ffffffffffffffff_r;
#if 0
int l = 99999999999999999999;
#endif
