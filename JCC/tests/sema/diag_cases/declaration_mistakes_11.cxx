// A variable in its own initializer, and an abstract class caught by value.
auto x = x + 1; // error
void self() {
    auto f = [&] { return f; }; // error
    auto v = sizeof(v); // error
    auto a = a; // error
    int w = sizeof(w);
    auto g = [] { int g = 1; return g; };
    struct Pair { int y; } pair = {1};
    auto y = pair.y;
    auto (*fn)(void*) -> int = (int (*)(void*))&fn;
    auto list = {list}; // error
}
struct Shape { virtual void draw() = 0; };
void handlers() {
    try {} catch (Shape& s) {}
    try {} catch (Shape* p) {}
    try {} catch (Shape s) {} // error
}
