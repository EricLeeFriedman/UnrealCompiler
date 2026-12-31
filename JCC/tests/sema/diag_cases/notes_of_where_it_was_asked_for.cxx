// flags: --messages
// What an error in a template or a generic lambda was asked for by, at most three up.
struct A {};
template <class T> void f(T t) { t.nope(); }  // error
template <class T> void g(T t) { f(t); }  // asked
void h() {
    g(A{});  // asked
    auto l = [](auto x) { x.other(); };  // error
    l(1);  // asked
}
