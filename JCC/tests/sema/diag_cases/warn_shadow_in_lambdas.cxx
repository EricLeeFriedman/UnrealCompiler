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
