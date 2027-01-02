// A base must be a class, main returns int and is no template, and a name in
// parentheses is called like any other, without the arguments' namespaces.
typedef int Int;
struct B {};
typedef B Alias;
B make();
int number();
struct A1 : Int {}; // error
struct A2 : decltype(number()) {}; // error
struct A3 : decltype(make()) {};
struct A4 : Alias {};
template <class T> struct A5 : T {};

struct S {
    static const double k = 1.0;  // error
    static const float f = 2;  // error
    static constexpr double c = 1;
    inline static const double i = 1;
    static const int n = 1;
    static int min(int a, int b) { return a < b ? a : b; }
};

template <class T> int main(); // error

namespace N {
struct X {};
void f(X);
}
void f(int);
void one();
void calls(N::X x) {
    (f)(1);
    (S::min)(1, 2);
    f(x);
    (f)(x); // error
    (one)(1); // error
}
void // error
main() {} // error
