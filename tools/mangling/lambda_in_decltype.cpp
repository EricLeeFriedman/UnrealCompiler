// The names of function templates given the closure of a lambda written in decltype, in a function,
// at namespace scope, in a second use in the same function, and beside a lambda that is a variable.
template <class F> int f(F) { return sizeof(F); }
template <class F> int g() { return sizeof(F); }

int one() {
    auto before = [](int) {};
    int a = g<decltype([](int) {})>();
    int b = g<decltype([](auto) {})>();
    int c = g<decltype(before)>();
    return a + b + c + f(before);
}

int two() { return g<decltype([](int) {})>(); }

using Closure = decltype([](int) {});
int three() { return g<Closure>(); }

template <class T> int four() { return g<decltype([](T) {})>(); }
int use_four() { return four<int>(); }
