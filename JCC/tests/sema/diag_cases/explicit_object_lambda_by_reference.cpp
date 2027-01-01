// predefines: #define _MSVC_LANG 202400L
// A lambda that takes itself by reference may write what it captured where the object it is called on is not const.
void f() {
    auto a = [n = 1](this auto &self) { return ++n; };
    auto b = [n = 1](this auto &&self) { return ++n; };
    a();
    b();
    int n = 1;
    auto c = [=](this auto &&self) { return ++n; };
    c();
    [=](this auto &&self) { return ++n; }();
}
void g() {
    const auto c = [n = 1](this auto &self) { ++n; }; // error
    c();
}
void h() {
    auto d = [n = 1](this auto const &self) { ++n; }; // error
    d();
}
