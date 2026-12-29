// flags: -Winteger-overflow -Werror
// A constant "+", "-" or "*" whose result its signed type does not hold.
typedef unsigned long long u64;
static const u64 a = 1 * 4608 * 1024 * 1024; // error
u64 b = 1024 * 1024 * 1024 * 1024 * 1024ull; // error
int c = -2147483647 - 2; // error
int d = -2147483647 - 1;
unsigned e = 4096u * 1024 * 1024 * 4;
long long f = 4608LL * 1024 * 1024;
void g(u64);
void h(int i) {
    g(65536 * 65536); // error
    i = 2147483647 + 1; // error
    u64 j = (u64)(4608 * 1024 * 1024 * i); // error
}
int not_taken = 0 ? 65536 * 65536 : 1;
int not_reached = 1 || 65536 * 65536;
long long edges[] = {
    -9223372036854775807ll - 1,
    -9223372036854775807ll - 2,          // error
    9223372036854775807ll + 1,           // error
    -4294967296ll * 2147483648ll,
    4294967296ll * 2147483648ll,         // error
    -4294967296ll * -2147483648ll,       // error
    3037000500ll * 3037000500ll,         // error
    3037000499ll * 3037000499ll,
    0 * -9223372036854775807ll,
};
