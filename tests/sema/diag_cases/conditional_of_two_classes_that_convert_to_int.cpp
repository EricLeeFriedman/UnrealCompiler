// "c ? a : b" of two classes, neither of which converts to the other, whose conversion functions
// give numbers: the built-in operator of those numbers, an int here ([expr.cond]/6).
struct C {
    operator int() { return 1; }
};

struct D {
    operator int() { return 2; }
};

int main(int argc, char**) {
    C c = {};
    D d = {};
    int x = argc > 1 ? c : d;
    static_assert(sizeof(argc > 1 ? c : d) == sizeof(int), "");
    return x - 2;
}
