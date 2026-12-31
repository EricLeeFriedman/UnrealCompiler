// A ## that makes no token, and bytes that are not UTF-8 in a literal with a prefix: errors, as in clang.
#define C(a, b) a##b
#define LOG(f, ...) g(f, ##__VA_ARGS__)
void g(int, ...);
void f() {
    int C(v, 1) = 0;
    C(v, 1) C(+, =) 1;
    LOG(1);
    LOG(1, 2);
    int x = C(v1, +) 1;  // error
}
const char* narrow = "ÿ";
const char* a = u8"À";  // error
const wchar_t* b = L"ÿ";  // error
const wchar_t* c = L"Ã©ðŸ˜€";
