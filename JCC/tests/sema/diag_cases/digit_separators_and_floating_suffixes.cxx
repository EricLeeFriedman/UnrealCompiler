// A digit separator stands between two digits; a floating number has no unsigned or size suffix.
int a = 1'000'000;
unsigned long long b = 0x1'FFull;
double c = 1.5e+1'0;
int d = 0'12;
long double e = 1.0L;
int f = 123'ms;  // error
float g = 1'e1;  // error
float h = 1.'0e1;  // error
int i = 0b'1010;  // error
double j = 0.1z;  // error
double k = 1.0uz;  // error
double l = 1.0ll;  // error
struct Micro {
    long double n;
};
constexpr Micro operator""us(long double n) { return Micro{n}; }
Micro m = 867.0us;
