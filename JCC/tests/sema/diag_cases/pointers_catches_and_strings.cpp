void pointers(void* vp, int* ip) {
    if (vp < 0) {}                    // error
    if (0 >= ip) {}                   // error
    if (vp == 0 || ip != nullptr) {}
}
void handlers() {
    try {} catch (int&&) {}           // error
    try {} catch (int&) {} catch (const char*) {}
}
char a[] = L"x";                      // error
wchar_t b[] = "x";                    // error
int c[] = "x";                        // error
unsigned short d[] = L"x";            // error
unsigned short e[] = u"x";            // error
char8_t f[] = "x";                    // error
void in_a_member() { struct { char16_t v[4]; } held = {L"ab"}; }   // error
char g[] = "x";
char h[] = u8"x";
unsigned char i[] = u8"x";
signed char j[] = "x";
wchar_t k[] = L"x";
char16_t l[] = u"x";
char32_t m[] = U"x";
char8_t n[] = u8"x";
const wchar_t* o[] = {L"x"};
