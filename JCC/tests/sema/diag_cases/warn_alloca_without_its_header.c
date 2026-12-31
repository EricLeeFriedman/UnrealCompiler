// flags: -Werror -Wint-to-pointer-cast
// MSVC's _alloca is a built-in function: C code that does not include <malloc.h> gets a pointer
// from it, not an int.
#pragma clang diagnostic ignored "-Wint-to-pointer-cast"
#pragma clang diagnostic warning "-Wint-to-pointer-cast"

char first(unsigned long long n) {
    char* p = (char*)_alloca(n);
    char* q = _alloca(n);
    p[0] = 1;
    q[0] = 2;
    return (char)(p[0] + q[0]);
}
