// flags: -Werror -Wdeprecated-comma-subscript
// "a[b, c]" is the comma operator in C++20, deprecated; in parentheses it is meant.
int a[5];
struct S { int operator[](int) { return 1; } };
int f(int i) { return a[i, 1]; }  // error
int m(S s) { return s[1, 2]; }  // error
int k() { return a[(0, 1)] + a[1]; }
template <class T> int g(T t) { return a[t, 2]; }  // error
