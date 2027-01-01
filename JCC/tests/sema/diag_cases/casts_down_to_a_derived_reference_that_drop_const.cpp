// A static_cast from a base to a reference of a derived class keeps const.
struct B {};
struct D : B { int x; };

void f(const B& b, B& m) {
    const D& dropped = static_cast<D&>(b);   // error
    D&& moved = static_cast<D&&>(b);         // error
    D& kept = static_cast<D&>(m);
    const D& same = static_cast<const D&>(b);
}
