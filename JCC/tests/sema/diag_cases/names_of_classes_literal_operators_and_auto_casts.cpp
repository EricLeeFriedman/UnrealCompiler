// What a member, a base, a literal operator and a cast or "new" to "auto" may not be.
typedef decltype(sizeof(0)) size_type;
int operator""_a(const char*);
int operator""_a(const char*, size_type);
int operator""_a(unsigned long long);
int operator""_a(char32_t);
int operator""_b(short);  // error
int operator""_b(const char*, int);  // error
int operator""_v(const char*, ...);
int operator""_c(char, int = 0);  // error
struct L {
    int operator""_d(const char*);  // error
    friend int operator""_e(long double);
};
struct B { int X; int Y; void Z(); };
struct Z : B { using B::Z; };  // error
struct X : B {
    using B::X;
    using B::Y;
};
struct E {
    enum Kind { E };  // error
    enum class Scoped { F };
};
struct Outer {
    struct Inner : Inner {};  // error
};
namespace N { struct Same {}; }
struct Same : N::Same {};
template<class T> struct A {
    struct Nested : A {};  // error
    struct Other;
};
template<class T> struct A<T>::Other : A {};
struct C { struct D : Same {}; };
void casts(int a) {
    auto p = auto(a);
    auto q = auto{a};
    auto r = auto(a, a);  // error
    auto s = auto{{a}};  // error
    new auto(a);
    new auto{{2}};  // error
    new decltype(auto)({1});  // error
}
struct binding_a {};
int made[1];
auto [binding_a] = made;  // error
template<class T> int variable_a = 0;
struct variable_a {};  // error
struct plain {};
int plain;
