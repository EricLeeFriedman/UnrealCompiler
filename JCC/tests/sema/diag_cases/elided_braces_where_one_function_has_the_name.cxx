// A list without the inner braces for a parameter that is an array: taken where one function alone has the name and it is
// named as a member, with its class or in parentheses, and by no overloaded one.
struct E2 { int a, b; };
struct One { int f(E2 (&&)[2]); static int g(E2 (&&)[2]); };
struct Two { int f(E2 (&&)[2]); int f(int); };
struct Made { template <class T> int f(T, E2 (&&)[2]); };
namespace N { int f(E2 (&&)[2]); }
int h(E2 (&&)[2]);
int v(One o, Two t, Made m) {
    int r = o.f({1, 2, 3, 4}) + One::g({1, 2, 3, 4}) + N::f({1, 2, 3, 4}) + (h)({1, 2, 3, 4});
    r += t.f({{1, 2}, {3, 4}});
    r += o.f({1, 2, 3, 4, 5});  // error
    r += t.f({1, 2, 3, 4});  // error
    r += m.f(1, {1, 2, 3, 4});  // error
    return r;
}
