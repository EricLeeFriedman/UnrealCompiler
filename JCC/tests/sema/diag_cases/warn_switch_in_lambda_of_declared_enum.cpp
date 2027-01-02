// flags: -Wswitch
enum E : int;
enum class F : unsigned char;
enum E : int { a, b };
enum class F : unsigned char { c, d };
int f(E e, F g) {
    switch (e) { case a: return 1; } // error
    switch (g) { case F::c: return 2; case F::d: return 3; }
    auto l = [](F h) {
        switch (h) { case F::c: return 1; } // error
        return 0;
    };
    return l(g);
}
