// "auto" where nothing tells what it stands for.
template <class T> struct U {};
void f(int n) {
    (void)sizeof(auto);  // error
    (void)alignof(auto);  // error
    U<auto>* v = nullptr;  // error
    (void)*(auto*)(&n);  // error
    (void)static_cast<auto>(n);  // error
    (void)dynamic_cast<auto*>(&n);  // error
    auto x = n;
    auto* p = new auto(x);
    auto l = [](auto a) -> auto { return a; };
    (void)static_cast<decltype(auto)>(x);
    (void)sizeof(decltype(x));
}
// (A trailing return type tells it in a cast too.)
int cast_from(int);
int (*cast_one)(int) = static_cast<auto (*)(int) -> int>(cast_from);
auto cast_two = reinterpret_cast<auto (*)(int) -> long>(cast_from);
