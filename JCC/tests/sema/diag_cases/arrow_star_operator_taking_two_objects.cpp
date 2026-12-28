// An operator->* declared for two class operands is an ordinary operator call; its result
// has the type the operator returns.
struct A;
struct B {};
A operator->*(B, B);

template <class T, class U> struct Same { static const bool value = false; };
template <class T> struct Same<T, T> { static const bool value = true; };

int main() {
    B b;
    static_assert(Same<decltype(b->*b), A>::value, "");
    static_cast<decltype(b->*b)*>(0);
}
