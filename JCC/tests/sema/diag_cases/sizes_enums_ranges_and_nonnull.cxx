// flags: -Wfortify-source -Wnonnull -Wunused-function -Wdeprecated-enum-compare -Wdeprecated-enum-enum-conversion -Wdeprecated-anon-enum-enum-conversion -Wdeprecated-enum-compare-conditional -Wdeprecated-enum-float-conversion -Wtautological-constant-out-of-range-compare
extern "C" { void* memcpy(void*, const void*, unsigned long long); void* memset(void*, int, unsigned long long); char* strcpy(char*, const char*); }
struct S { char a[4]; int b; };
void sizes(const char* p, char* h) {
    char d[4];
    S s;
    memcpy(d, p, 4);
    memcpy(d, p, 5); // error
    memset(d, 0, 8); // error
    strcpy(d, "abc");
    strcpy(d, "abcd"); // error
    memcpy(&s, p, sizeof s);
    memcpy(&s, p, sizeof s + 1); // error
    memcpy(s.a, p, 6);
    memcpy(h, p, 99);
    if (sizeof(int) > 8) memcpy(d, p, 40);
}
__attribute__((nonnull)) void all(int*, int);
void second(int* a, int* b) __attribute__((nonnull(2)));
void one(int* a, int* b __attribute__((nonnull)));
__attribute__((returns_nonnull)) int* result(int n) {
    if (n) return nullptr; // error
    return (int*)0; // error
}
void nulls(int* p) {
    all(0, 0); // error
    all(p, 0);
    second(0, p);
    second(p, 0); // error
    one(0, p);
    one(p, 0); // error
}
enum E { e0 }; enum F { f0 }; enum { u0 };
void enums(E e, F f, bool c, double d) {
    (void)(e == e);
    (void)(e == f); // error
    (void)(e + f); // error
    (void)(e | u0); // error
    (void)(c ? e : f); // error
    (void)(c ? e : e);
    (void)(e * d); // error
    (void)(e + 1);
}
void ranges(unsigned char u, signed char c, int i, unsigned n) {
    struct { unsigned two : 2; } v = {};
    (void)(u == 300); // error
    (void)(u < -1); // error
    (void)(c > 200); // error
    (void)(i == 0x100000000ll); // error
    (void)(u <= 255);
    (void)(n == -1);
    (void)(v.two == 8);
}
static void nobody() {} // error
static void somebody() {}
namespace { void hidden() {} extern "C" void seen() {} } // error
__attribute__((unused)) static void meant() {}
void user() { somebody(); }
// What a reference is bound to may be of any size, and a NUL inside a literal ends what is copied.
void referred(char (&d)[4], void* q, void*& p) {
    memcpy(d, q, 8);
    memset(&p, 0, 16);
    char e[4];
    strcpy(e, "ab\0cd");
}
bool converted(signed char c) {
    if (false) return c == 300;
    return c == 0xffffffffu;
}
