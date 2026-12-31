// flags: -Werror -Wimplicit-int-conversion
// Integers put in a narrower type where bits can be lost, and those where none can.
typedef unsigned long long u64;
typedef unsigned short u16;
typedef unsigned char u8;
struct Flags { unsigned on : 1; unsigned size : 31; };
struct Table { int& operator[](int at); };
void take(int);
void chars(int i, short s, char c, u8 u) {
    char a = i;  // error
    u8 b = u << 1;  // error
    u8 d = i / 1000000;  // error
    short e = s + i;  // error
    char f = c + c;
    char g = c * c;
    u8 h = u & i;
    u8 k = i & 0xff;
    u8 l = i >> 24;
    char m = '0' + i % 10;
    c += i;
    s = s + 1;
    c = static_cast<char>(i);
    u8 o = (i, u);
    u8 q = (i, s);  // error
    u8 r = (u + (i, 7u)) & 0xff;
    u8 v = u ^ (i, 7);
}
void wide(u64 n, long long v, Table& t, Flags& flags) {
    int a = n;  // error
    unsigned b = v;  // error
    take(n);  // error
    t[n] = 0;  // error
    int c = sizeof(flags);
    int d = n & 0xffff;
    int e = n % 100;
    int f = v >> 32;
    int g = static_cast<int>(n);
    flags.size = 8 * sizeof(int) - flags.on;
    u16 h = n;  // error
    bool some = n;
    signed char i = 'a';
    int j = i & n;
    int k = v & n;  // error
}
template <typename T> void* measured(void* (*make)(int, int)) { return make(sizeof(T), alignof(T)); }
