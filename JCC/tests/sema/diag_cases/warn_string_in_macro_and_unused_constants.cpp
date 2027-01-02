// flags: -Wconversion -Wunused-const-variable
#define ALWAYS_FAILS() fail(!"not to be reached")
void fail(bool);
static constexpr float kept = 3.0f;
static constexpr float half = kept / 2.0f; // error
namespace {
constexpr int f() { return 1; }
constexpr int made = f(); // error
const double product = kept * 2; // error
const int size = sizeof(int) * 4; // error
}
void g() { ALWAYS_FAILS(); } // error
void h() { fail(1 == 1 && "a message"); }
