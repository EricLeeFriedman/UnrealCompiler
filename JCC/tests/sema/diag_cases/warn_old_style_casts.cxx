// flags: -Werror -Wold-style-cast
// "(T)x" in C++, each line as clang 20 has it.
typedef void V;
struct S { int a = (int)1.5; S() : a((int)2.5) {} void m(long long v = (long long)3); };  // error
int g = (int)3.5;  // error
int arr[(int)4];  // error
template <class T> int t(T x) { return (int)x; }  // error
template <class T> void u(T x) { (void)x; (V)x; }
void f(int i, const char* c, char* d) {
    (void)i;
    V();
    (V)i;
    long l = (long)i + int(i) + static_cast<int>(i);  // error
    d = (char*)c;  // error
    auto x = [](int k) { return (short)k; };  // error
    switch (i) { case (int)1: break; }  // error
    t(i); u(i);
    if ((bool)i) {}  // error
    int* p = (int*)0;  // error
}
enum E { A = (int)1 };  // error
static_assert((int)1.0 == 1, "");  // error
namespace n_ { typedef void V; } void other_(int i) { (const void)i; (n_::V)i; }
