// A private constructor is not called for a string literal either, and a variable of a namespace is
// defined with the const it was declared with.
class R {
    R(const char*);
public:
    R();
};
R f() {
    return "x";  // error
}
void g(R);
void h() {
    g("x");  // error
    R r = "x";  // error
    R s;
}
namespace A {
    extern const R V;
    extern const int W;
    extern const R U;
}
R A::V;  // error
const int A::W = 1;
const R A::U;
