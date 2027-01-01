// An "auto" parameter left out has nothing to be deduced from, whatever its default.
void g() {
    auto f = [](auto x, auto y = 2) { return x + y; };
    f(1, 2);
    f(1);  // error
    auto h = [](auto x, int y = 2) { return x + y; };
    h(1);
    auto v = [](auto... a) {};
    v();
    auto w = [](auto x = 1) { return x; };
    w.operator()<int>();
    w();  // error
}
