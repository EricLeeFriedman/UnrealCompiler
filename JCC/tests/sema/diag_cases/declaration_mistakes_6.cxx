// More mistakes of declaration, each beside what may be written instead.
namespace Spaces { void inner(); }
struct Base {};
struct Holder {
    operator auto() { return 1; }
    operator int() { return 1; }
    extern void stored(); // error
    static int& bound;
};
struct Twice {
    operator auto() { return 1; }
    operator decltype(auto)() { return 1; }
};
int& Holder::bound; // error
int chosen;
struct Given { static constexpr int const& first = chosen; static constexpr int& second = chosen; };
constexpr int const& Given::first;
constexpr int& Given::second;
namespace Spaces { struct Held {}; }
int Spaces::Held::* fine;
int Spaces::* wrong; // error
typedef int ~Base; // error
struct Derived : typename Base {}; // error
template <class T> struct T::Member {}; // error
typedef Base Alias;
struct Friends {
    friend class Alias; // error
    friend Base;
};
void body() {
    void Spaces::inner(); // error
    if (int declared()) {} // error
    if (int declared_first(); true) {}
    for (; int declared_again();) {} // error
    for (; int number(0);) {} // error
    for (; int counted = 0;) {}
}
