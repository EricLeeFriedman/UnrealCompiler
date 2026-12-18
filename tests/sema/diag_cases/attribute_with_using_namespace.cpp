// A GNU attribute after the name of a using directive, and a standard one before it.
namespace A {
    namespace B { int one; }
    using namespace B __attribute__((strong));
}
namespace C {
    namespace D { int two; }
    [[gnu::strong]] using namespace D;
}
int use() { return A::one + C::two; }
