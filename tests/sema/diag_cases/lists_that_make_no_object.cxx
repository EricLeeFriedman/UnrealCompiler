// A list in braces that cannot make what is returned, cast to, given to new, an argument or a variable, or that narrows a value.
namespace std {
template <class T> class initializer_list {
    const T* first;
    const T* last;
};
}
struct Pair { int x; int y; };
struct Rows { Pair rows[2]; short last; };
struct Text { char text[4]; int n; };
struct Derived : Pair { int z; };
struct Numbers { Numbers(std::initializer_list<int>); Numbers(int, const char*); };
struct Named { Named(const char*); };
struct Slow { explicit Slow(int); Slow(int, int); };
struct Flags { bool on; };
enum Plain { one };
enum class Fixed : int { a };
template <class T> struct Two { T a; T b; };

Pair returned(int i, double d, int* p, int way) {
    if (way == 1) return {1, 2};
    if (way == 2) return {};
    if (way == 3) return {i, d};              // error
    if (way == 4) return {1, 2, 3};           // error
    if (way == 5) return {p};                 // error
    return {1.5};                             // error
}
Numbers made(int i, double d, int way) {
    if (way == 1) return {1, 2, 3};
    if (way == 2) return {i, "a"};
    if (way == 3) return {1, d};              // error
    return {i, i, 2.5};                       // error
}
Slow slow(int way) {
    if (way == 1) return {1, 2};
    return {1};                               // error
}
void cast(int i, long long big, Plain e, const char* s) {
    Pair{1, i};
    Two<short>{1, 2};
    Two<short>{1, i};                         // error
    int{i};
    int{big};                                 // error
    float{e};                                 // error
    Fixed{1};
    Plain{1};                                 // error
    Flags{i};                                 // error
    Flags{i == 1};
    Rows{1, 2, 3, 4, 5};
    Rows{{{1, 2}, {3, 4}}, 5};
    Rows{1, 2, 3, 4, i};                      // error
    Rows{1, 2, 3, 4, 5, 6};                   // error
    Text{"abc", 1};
    Text{{"abc"}, 1};
    Derived{1, 2, 3};
    Derived{{1, 2}, 3};
}
void allocated(int i, double d) {
    new Pair{1, 2};
    new Pair{1, d};                           // error
    new Numbers{1, 2};
    new Numbers{1, d};                        // error
    new char{static_cast<char>(i)};
    new char{i + 1};                          // error
}
void take(std::initializer_list<int>);
void names(std::initializer_list<Named>);
void variables(int i, double d, int* p) {
    std::initializer_list<int> list = {1, i};
    std::initializer_list<int> wrong = {1, d};      // error
    std::initializer_list<Named> named = {"a", "b"};
    std::initializer_list<Named> number = {"a", p}; // error
    Slow direct{1};
    Slow copied = {1};                        // error
    Named designated = {.name = "a"};         // error
    const Pair& bound = {1, 2};
    const Pair& narrowed = {1, d};            // error
    take({1, 2});
    take({1, d});                             // error
    names({"a"});
}
