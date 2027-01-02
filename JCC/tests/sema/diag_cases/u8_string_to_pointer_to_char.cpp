// predefines: #define __cpp_char8_t 201811L
const char* p = u8"ab";  // error
const char8_t* q = u8"ab";
const char8_t* r = u8"a" u8"b";
const char* s = "ab";
