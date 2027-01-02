void f(int) __attribute__((unavailable));
void f(long);
__attribute__((unavailable)) int n;
template<class T> struct S { enum E { A __attribute__((unavailable)) }; };
void g() {
    f(0); // error
    f(0l);
    n = 1; // error
    auto a = S<int>::E::A; // error
    const int *p = new const int; // error
    const int *q = new const int(1);
    const int *r = new const int{};
    struct C { C() {} };
    const C *c = new const C;
}
__attribute__((unavailable)) void h() { n = 2; }
