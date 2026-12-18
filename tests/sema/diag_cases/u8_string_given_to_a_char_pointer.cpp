// A u8 string is char8_t from C++20 and char before it; the standard is not known, so no error.
const char* a = u8"hi";
void f() {
    const char* b = u8"def";
}
