// A class reached through two virtual bases is one base all the same: the way up to it is a conversion like any other,
// and the way down from it is not static_cast's.
struct Root { int d; };
struct Middle : virtual Root {};
struct Leaf : virtual Middle {};
struct Both : Middle, virtual Leaf {};
void up(Leaf* l, Both* b) {
    (void)static_cast<Root*>(l);
    (void)static_cast<Root&>(*l);
    (void)static_cast<Root*>(b);
}
void down(Root* r) { (void)static_cast<Leaf*>(r); }  // error
