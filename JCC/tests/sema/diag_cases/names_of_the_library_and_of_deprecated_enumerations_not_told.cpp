// flags: -Wunused-value -Wdeprecated-declarations
// A function with a name of the C library but another type is another function, and a deprecated enumeration's enumerators may use each other.
extern "C" unsigned round(unsigned);
extern "C" void floor(int);
extern "C" float ceilf(double);
extern "C" double fmin(float, double);
extern "C" double trunc(double);
extern "C" float truncf(float);
extern "C" int abs(int);
enum [[deprecated]] E { a, b = a + 1, c = b };
enum class [[deprecated]] F { a, b = a + 1 };
int f() {
    round(2);
    floor(2);
    ceilf(1);
    fmin(1, 2);
    trunc(1);  // error
    truncf(1);  // error
    abs(1);  // error
    return b;  // error
}
