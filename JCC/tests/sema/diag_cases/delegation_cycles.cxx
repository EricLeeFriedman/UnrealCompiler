// Constructors that leave their work to each other never do it.
struct Own {
    Own() : Own() {}  // error
};
struct Pair {
    Pair() : Pair(1) {}
    Pair(int) : Pair() {}  // error
};
struct Three {
    Three() : Three(1) {}
    Three(int) : Three("a") {}
    Three(const char*) : Three() {}  // error
};
struct Outside {
    Outside();
    Outside(int);
};
Outside::Outside() : Outside(1) {}
Outside::Outside(int) : Outside() {}  // error

struct Chain {
    Chain() : Chain(1) {}
    Chain(int x) : Chain(x, 0) {}
    Chain(int, int) {}
};
struct Braced {
    Braced() : Braced{2} {}
    Braced(int) {}
};
