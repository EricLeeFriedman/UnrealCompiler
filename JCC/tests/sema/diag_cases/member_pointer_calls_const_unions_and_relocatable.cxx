// A call through a member pointer keeps the function's ref-qualifier, a const object with an anonymous union needs a value,
// and __is_trivially_relocatable asks for a defined class.
struct X {
    void ref() &;
    void cref() const&;
    void moved() &&;
};
X make();
void calls(X x) {
    (make().*&X::ref)();    // error
    (x.*&X::moved)();       // error
    (make().*&X::cref)();
    (make().*&X::moved)();
    (x.*&X::ref)();
}

struct U { union { int a; }; };
const U u;                  // error
struct Given { union { int a = 1; int b; }; };
const Given given;

struct S;
void traits() {
    bool b = __is_trivially_relocatable(S);  // error
}

void closures(int i) {
    auto x = [i] { return i; };
    decltype(x) y;          // error
    decltype(x) z = x;
    auto e = [] {};
    decltype(e) w;
}
