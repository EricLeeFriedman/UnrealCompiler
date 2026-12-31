// flags: -Werror -Wfloat-conversion -Wsign-conversion -Wshadow
// A library asks whether the compiler has a warning before it turns it off: the answer is yes for every one clang has.
struct Room { void reserve(const unsigned long long count); };
void before(Room& r, unsigned n) {
    r.reserve(n / 4.0 + 1);  // error
}
#pragma clang diagnostic push
#if __has_warning("-Wfloat-conversion")
#pragma clang diagnostic ignored "-Wfloat-conversion"
#endif
#if __has_warning("-Wshadow")
#pragma clang diagnostic ignored "-Wshadow"
#endif
int n;
void between(Room& r, unsigned n) {
    r.reserve(n / 4.0 + 1);
}
#pragma clang diagnostic pop
void after(Room& r, unsigned k) {
    r.reserve(k / 4.0 + 1);  // error
}
#if __has_warning("-Wno-such-warning-uc") || !__has_warning("-Wall") || !__has_warning("-W#warnings")
#error wrong answers
#endif
