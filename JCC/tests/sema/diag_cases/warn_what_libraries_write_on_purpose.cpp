// flags: -Wall -Wextra
// Of a class's own operators, of two constants and in a const member function there is nothing to say; of the built-in
// ones and of variables there is.
struct Rule {};
struct Made {};
Made operator>(char, Rule);
Made operator>(Made, char);
struct Names { Names& operator,(const char*); };
struct Symbols { Names operator+=(const char*); };
void take(bool);
void written(Rule rule, Symbols symbols) {
    auto made = '(' > rule > ')';
    (void)made;
    symbols += "a", "b", "c";
    const int least = -2147483647;
    take(least > 2u);
    take(-1 > 2u);
    take((-1 > 2u));
    take(2u < -1);
}
struct Range {
    int* first;
    const int* begin() const { return first; }
    int* begin() { return first; }
    const int* end() const { return first + 1; }
    int* end() { return first + 1; }
    int sum() const {
        for (auto it = begin(), last = end(); it != last; ++it) return *it;
        return 0;
    }
};
void plain(int a, unsigned u) {
    take(0 < a < 5);  // error
    take(a < u);  // error
    1, take(true);  // error
}
