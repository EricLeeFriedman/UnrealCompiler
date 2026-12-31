// A const number whose value is known only when the program runs, and a range-for's reference, are
// captured like any variable.
struct Pin {
    bool input() const;
    int direction;
};
struct Holder {
    Pin* operator->() const;
};
struct Items {
    const int* begin() const;
    const int* end() const;
};
void f(Holder held, Pin* pin, const Items& items, int x) {
    const bool a = held->input();
    const bool b = pin->direction == 1;
    const bool c = x == 1;
    const int d = 3;
    auto l1 = [] { return a; };  // error
    auto l2 = [] { return b; };  // error
    auto l3 = [] { return c; };  // error
    auto l4 = [] { return d; };
    for (const int& item : items) {
        auto l5 = [] { return item; };  // error
    }
}
