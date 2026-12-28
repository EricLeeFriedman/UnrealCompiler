// A wide string literal converts to wchar_t*, char16_t* and char32_t* as a narrow one does to char*
// (clang and MSVC accept it with a warning).
wchar_t* w = L"wide";
char16_t* u = u"sixteen";
char32_t* U = U"thirty-two";
void take(wchar_t*);
void use() { take(L"x"); }
