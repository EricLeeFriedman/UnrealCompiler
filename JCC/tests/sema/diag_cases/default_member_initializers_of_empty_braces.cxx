// flags: --messages
struct S {};
struct V { static constexpr int value = 1; };
template <class T> struct W { int n = T::value; int m; }; // error
void f() {
    W<V> a{};
    W<S> b{1, 2};
    W<S>* c = nullptr;
    W<S> d{}; // asked
}
