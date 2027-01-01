// flags: -Wno-invalid-specialization
// "[[clang::no_specializations]]" is no error where the flag says so.
template <class T> struct [[clang::no_specializations]] Mine {};
template <> struct Mine<int> {};
int wrong = missing;  // error
