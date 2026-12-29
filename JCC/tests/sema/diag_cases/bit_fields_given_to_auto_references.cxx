// "auto&&" binds everything but a bit-field that is not const: that is an lvalue of no address.
struct S { int b : 4; const int c : 3; int whole; };
int given(S& s, const S& k) {
    auto&& a = s.b;  // error
    auto&& d = (s.b = 2);  // error
    auto&& e{s.b};  // error
    auto&& f = ++s.b;  // error
    auto&& g = s.c;
    auto&& h = k.b;
    auto&& i = s.b++;
    auto&& j = +s.b;
    auto&& l = s.whole;
    auto&& m = (s.whole = 3);
    const auto& n = s.b;
    auto& o = s.b;  // error
    const auto&& q = +s.b;
    return a + d + e + f + g + h + i + j + l + m + n + o + q;
}
template <class T> int in_template(T& s) {
    auto&& a = s.b;  // error
    auto&& b = s.whole;
    return a + b;
}
int used(S& s) { return in_template(s); }
