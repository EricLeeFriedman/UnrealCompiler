void v();
struct C { void set(); void go() { if (set()) {} } };                    // error
auto f1(int i) { if (i) return 1; return 1.0; }                          // error
auto f2(int i) { if (i) return; return 1; }                              // error
void g(bool c) {
    if (v()) {}                                                          // error
    while (v()) {}                                                       // error
    for (; v();) {}                                                      // error
    bool b = !v();                                                       // error
    bool d = c && v();                                                   // error
    int x = v() ? 1 : 2;                                                 // error
    do {} while (v());                                                   // error
    auto l = [](int i) { if (i) return 1; return 1.0; };                 // error
}
