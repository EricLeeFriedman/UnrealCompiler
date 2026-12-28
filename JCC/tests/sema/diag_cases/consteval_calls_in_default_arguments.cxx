// A consteval call in a default argument or a member's initializer is evaluated where that is used: a throw there is no error by itself.
consteval int foo(int x) {
    if (x) throw 1;
    return 0;
}
int declared(int x = foo(1));
struct Member {
    int a = foo(1);
};
int given(int x = foo(1));
consteval bool all(bool x = foo(1) != 0) { return true; }
constexpr bool b = all(true);
auto l = [](int x = foo(1)) { return x; };
void block() { int inner(int x = foo(1)); }
int now = foo(1);  // error
