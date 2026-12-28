extern const char text[32];
char* found = __builtin_char_memchr(text, 123, 32);
const char* also = __builtin_char_memchr(text, 123, 32);
