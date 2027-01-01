// "4d" or "10ms" where no operator of the standard library's suffix is in reach is an error; no compiler has a number suffix of those.
namespace n {
struct day {};
constexpr day operator""d(unsigned long long) { return {}; }
}
void with() { using namespace n; day x = 4d; }
void without() {
    auto a = 4d;    // error
    auto b = 10ms;  // error
    auto c = 2.5f + 1u + 3ll + 0x1d + 1e5 + 0b1;
    (void)c;
}
