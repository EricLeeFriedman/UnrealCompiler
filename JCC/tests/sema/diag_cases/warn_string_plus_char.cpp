// flags: -Werror -Wstring-plus-char
struct A { A operator+(char) const; };
void f(const char* s, wchar_t* w, int* n, A a) {
    char arr[4];
    const char* x = s + 'c';  // error
    x = 'c' + s;  // error
    x = arr + 'c';  // error
    x = s + ('c');
    w = w + L'c';  // error
    a = a + 'c';
    n = n + 'c';
    x = s + 1;
    x = s + x[0] - 'a';
    int k = s[0] + 'c';
#pragma clang diagnostic ignored "-Wstring-plus-char"
    x = s + 'c';
}
