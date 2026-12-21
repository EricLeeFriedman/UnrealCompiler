// A structured binding of a class that has no members of its own binds the members of its one
// base, however far down, and a friend of the class may bind a private base's public members.
struct Base { int a; int b; };
struct Mid : Base {};
struct Leaf : Mid {};

struct Hidden { int a; };
struct Derived : private Hidden {
    friend int bind_hidden();
};

int bind_hidden() {
    Derived d = {};
    auto [a] = d;
    return a;
}

int bind_leaf(Leaf &l) {
    auto [x, y] = l;
    return x * 10 + y;
}
