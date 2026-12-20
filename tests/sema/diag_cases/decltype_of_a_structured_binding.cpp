// decltype of a structured binding names the type of the member as declared, so a reference
// member stays a reference and a const object makes its members const.
template <class T, class U> struct Same { static const bool value = false; };
template <class T> struct Same<T, T> { static const bool value = true; };

struct S { int a; int &r; };

template <class T> void check(T) {}

void f(S &s, const S &cs) {
    auto [a, r] = s;
    static_assert(Same<decltype(a), int>::value, "");
    static_assert(Same<decltype(r), int &>::value, "");
    const auto [ca, cr] = cs;
    static_assert(Same<decltype(ca), const int>::value, "");
    static_assert(Same<decltype(cr), int &>::value, "");
    decltype(a) x = 0;
    decltype(r) y = s.a;
    check(x);
    check(y);
}
