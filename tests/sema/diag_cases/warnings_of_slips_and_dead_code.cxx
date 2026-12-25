// flags: -Wunreachable-code-aggressive -Wparentheses -Wself-assign -Wsizeof-pointer-div -Wsizeof-array-div -Wsizeof-array-argument -Wstring-compare -Wswitch-bool -Wself-move
int logical_not(int a, int b) { return !a == b; }  // error
int bitwise(int a, int b) { return a & 2 | b; }  // error
int shift(int a, int b) { return a << b + 1; }  // error
bool chain(int a) { return 0 < a < 10; }  // error
int pointer_div(int* p) { return sizeof(p) / sizeof(*p); }  // error
int array_div() { short a[4]; return sizeof(a) / sizeof(int); }  // error
int parameter_size(int a[4]) { return sizeof(a); }  // error
bool literal_compare(const char* p) { return p == "x"; }  // error
void over_bool(bool b) { switch (b) { default: break; } }  // error
struct Member { int a; void f() { a = a; } };  // error
namespace std { template <class T> T&& move(T& t); }
void moved_into_itself(int x) { x = std::move(x); }  // error
void after_return() { return; after_return(); }  // error
void after_break(int x) { for (;;) { break; x = 1; } }  // error
int return_twice() { return 1; return 2; }  // error
int both_leave(int x) { if (x) return 1; else return 2; x = 3; }  // error
int bytes_of_ints() { int x[4]; return sizeof(x) / sizeof(char); }  // error
void into_a_block(int x) { goto in; if (x) { return; in: into_a_block(x); } }  // error
