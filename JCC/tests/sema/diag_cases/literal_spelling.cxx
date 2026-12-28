auto g0 = 0x1Fu + 0b101ull + 017 + 1'000'000 + 5ui64 + 3i8 + 1uz;
auto g1 = 09.5 + 09e1 + 0x1p-3f + .5L + 1.0e+10 + 0xep1;
int a0 = 0'xff; // error
int a1 = 0b12; // error
int a2 = 09; // error
int a3 = 1xyz; // error
int a4 = 1lz; // error
double a5 = 1e+; // error
double a6 = 0x1.0; // error
double a7 = 0x.p0; // error
int a8 = 5i64u; // error
int c0 = 'ab';
char c1 = '\x7f';
wchar_t c2 = L'\xffff';
int c3 = L'ab'; // error
int c4 = u8'ab'; // error
char c5 = 'é'; // error
char c6 = '\x100'; // error
char c7 = '\400'; // error
const char* s0 = "\u2318 é \x41\101\0 \u{1F600}\o{101}";
const char* s1 = R"(\u{} \x)";
const char* s2 = "\x100"; // error
const char* s3 = "\uD800"; // error
const char* s4 = "\u12"; // error
const char* s5 = "\u{}"; // error
const char* s6 = "\x"; // error
#if 0
int skipped = 0b12;
#endif
#define UNUSED 1xyz
auto joined = u"a" "\x1ff";
auto joined_after = "\x1ff" L"a";
auto not_joined = "a" "\x1ff"; // error
auto wide_ok = U'\U0001F600';
auto wide_string = u"\U0001F600😀";
auto two_units = u'\U0001F600'; // error
auto two_units_raw = L'😀'; // error
enum Named { n0 [[deprecated]] = 1 };
enum Wrong { n1 [[noreturn]] }; // error
