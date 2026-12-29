// flags: -Werror -Wshadow
void local(int v) {
    auto captured = [v] { int v = 1; return v; };  // error
    auto by_default = [&] { int w = v; { int v = 2; return v + w; } };  // error
    auto untouched = [&] { int v = 1; return v; };
    auto nothing = [] { int v = 1; return v; };
    auto param = [](int v) { return v; };
}
struct S {
    int a;
    void f() {
        auto by_this = [this] { int a = 1; return a; };  // error
        auto with_param = [this](int a) { return a; };  // error
        auto uses_member = [&] { int a = 1; return a + this->a; };  // error
        auto copy = [*this] { int a = 1; return a; };  // error
        auto no_this = [=] { int a = 1; return a; };
        auto nothing = [] { int a = 1; return a; };
    }
};

// A constructor's parameter that hides a member and is changed, with no other warning turned on.
class A {
    int f1, f2;
    A(int f1, int f2) : f1(f1) {
        f1 = 3;  // error
        f2++;  // error
    }
};

// Not where a default captures nothing of that name: only its type is asked, a constant is read, or it is static.
void use(int);
void not_captured(int v) {
    const int k = 3;
    static int s = 4;
    auto typed = [=] { decltype(v) q = 1; int v = 2; use(q + v); };
    auto constant = [=] { int q = k; int k = 2; use(q + k); };
    auto kept = [=] { int q = s; int s = 2; use(q + s); };
}
struct T {
    int a;
    void f(int a) {  // error
        auto l = [this] { int a = 2; use(a); };  // (hides the parameter, which is not captured)
    }
};
