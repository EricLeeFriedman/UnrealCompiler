// What a lambda cannot return or capture, and a class defined in a scope nobody declared.
void gives_array() { auto l = [](int i) -> int[] { return 0; }; } // error
void gives_function() { auto l = []() -> void() {}; } // error
void temporary_capture() { [&x = 1] {}; } // error
struct S { S(int); };
void temporary_object() { [&x = S(1)] {}; } // error
class Unknown::Bar {}; // error
int& same(int& r);
const S make();
void valid() {
    int i = 0;
    const int& z = 1;
    [&x = z] { return x; };
    [&y = i] {};
    [a = &i] {};
    [&b = same(i)] {};
    [&c = make()] {};
    auto l = []() -> int* { return nullptr; };
}
namespace N { template <class T> struct B; }
template <class T> struct N::B {};
struct O { struct I; };
struct O::I { int a; };
