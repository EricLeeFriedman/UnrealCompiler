// predefines: #define _MSVC_LANG 202400L
// A lambda that takes itself by value works on its own copy: what it captured is not const in it. One that takes itself as
// const is.
void f() {
    auto a = [n = 5](this auto) { n = 10; };
    auto b = [n = 5](this auto self) { n += 1; return n; };
    auto c = [n = 5](this auto const) { n = 10; }; // error
    auto d = [n = 5](this auto const &) { n = 10; }; // error
    a();
    b();
}
