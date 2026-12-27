struct B {};
struct D : B {};
struct S { B&& m; };
void Braces(D d) {
    S a{d};  // error
    B&& r{d};  // error
    B&& s{static_cast<D&&>(d)};
}
B&& Returned(D& d) {
    return d;  // error
}
B&& Moved(B b) {
    return b;
}
struct R { int operator==(R) const; };
struct P { void* operator==(P) const; };
void Compare(R a, R b, P c, P d) {
    bool x = a != b;
    bool y = c != d;  // error
}
enum E1 : bool { A1, B1, C1 };  // error
enum E2 : long long { M = 9223372036854775807LL, N };  // error
enum E3 : unsigned long long { O = 18446744073709551614ULL, P1 };
void Arrays(int n) {
    int a[n] = {1};  // error
    int b[n];
    const int c = 2;
    int e[c] = {1};
}
constexpr int ar[] = {1, 2, 3};
template<int N> concept Big = N > 1;
template<class T> requires Big<0[ar]> void Take(T) {}
void Use() {
    Take(1);  // error
}
