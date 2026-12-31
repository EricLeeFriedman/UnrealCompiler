// A class that is never defined or is abstract, copied out, captured, taken by a lambda or looked into by a template.
struct Never;
Never* never_pointer();
struct Shape { virtual void draw() = 0; };
Shape* shape_pointer();
struct Later;
Later* later_pointer();
template <class T> int reads(T* p) { return p->value; }  // error
template <class T> void releases(T* p) { p->release(); }  // error
template <class T> int reads_later(T* p) { return p->value; }
struct Holder { static Shape* one; static Never other; static Shape made; };  // error
void uses(Never& never, Shape& shape) {
    auto& kept = *never_pointer();
    auto* pointer = never_pointer();
    auto& kept_shape = *shape_pointer();
    auto copied = *never_pointer();  // error
    auto copied_shape = *shape_pointer();  // error
    for (auto x : *never_pointer()) {}  // error
    auto [a, b] = *never_pointer();  // error
    auto by_reference = [&never] {};
    auto by_copy = [never] {};  // error
    auto takes_reference = [](Never& n, Shape& s) {};
    auto takes_never = [](Never n) {};  // error
    auto takes_shape = [](Shape s) {};  // error
}
void calls(Never* never) {
    reads(never);
    releases(never);
    reads_later(later_pointer());
}
struct Later { int value; };
class Base {
    Base(int);
protected:
    Base(char);
public:
    Base();
};
struct Good : Base {
    Good() : Base() {}
    Good(char c) : Base(c) {}
};
struct Bad : Base {
    Bad() : Base(1) {}  // error
};
