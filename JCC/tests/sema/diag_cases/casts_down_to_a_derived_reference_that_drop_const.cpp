// A static_cast from a base to a reference of a derived class keeps const.
struct B {};
struct D : B { int x; };

void f(const B& b, B& m) {
    const D& dropped = static_cast<D&>(b);   // error
    D&& moved = static_cast<D&&>(b);         // error
    D& kept = static_cast<D&>(m);
    const D& same = static_cast<const D&>(b);
}

// An explicit conversion function gives the reference.
struct Related : B { int e; };
struct Giver { explicit operator B&() const; };
struct Inheriting : Giver {};
struct Nothing { explicit operator int() const; };
void given(const Giver& giver, const Inheriting& inheriting, Nothing& nothing) {
    B& first = static_cast<B&>(giver);
    B& second = static_cast<B&>(inheriting);
    B& third = static_cast<B&>(nothing);  // error
}
