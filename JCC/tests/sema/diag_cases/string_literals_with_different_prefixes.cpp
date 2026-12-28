// Adjacent string literals are one literal: they have one prefix, or some have none.
const char* plain = "a" "b" R"(c)";
const wchar_t* wide = L"a" "b" L"c";
const wchar_t* wide_later = "a" L"b" "c";
const char16_t* raw = u"a" uR"(b)" "c";
#define BOTH(a, b) a b
const wchar_t* from_a_macro = BOTH(L"a", "b");
const void* mixed = L"a" u"b";  // error
const void* mixed_apart = u8"a" "b" U"c";  // error
const void* mixed_raw = u"a" LR"(b)";  // error
const void* mixed_in_a_macro = BOTH(L"a", u8"b");  // error
template <class T> const void* in_a_template() { return U"a" L"b"; }  // error
