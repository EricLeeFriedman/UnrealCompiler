// The name of a member or a function that says of several things none, and pointers and references that nothing converts.
struct Base { int n; void m(); static int one; int u(int); int v(int); int v(char); };
struct Left : Base {};
struct Right : Base {};
struct Both : Left, Right {};
struct Below : Both {};
struct Virtual : virtual Base {};
struct Private : private Base { friend bool inside(int Base::*a, int Private::*b) { return a == b; } };
auto twice_data = &Both::n;  // error
auto twice_function = &Both::m;  // error
auto twice_below = &Below::n;  // error
auto twice_static = &Both::one;
auto once = &Left::n;
auto in_virtual = &Virtual::n;

struct Beside : Base { using Base::u; int u(char); };
struct Brought : Base { using Base::v; };
struct Hides : Base { using Base::u; int u(int); };
struct Data : Base { using Base::n; };
auto beside = &Beside::u;  // error
auto brought = &Brought::v;  // error
auto hides = &Hides::u;
auto data = &Data::n;
int (Beside::*told)(char) = &Beside::u;

namespace N { int f(int); int g(int); template <class T> int h(T); }
using namespace N;
int f(char);
int h(char);
auto several = f;  // error
auto with_template = h;  // error
auto alone = g;
auto named = N::f;
int (*chosen)(int) = f;

struct Bits {
    int b : 3;
    int c;
    void own() { auto&& r = b; }  // error
    void constant() const { auto&& r = b; }
};
void bits(Bits s, const Bits k) {
    auto&& r = s.b;  // error
    auto&& whole = s.c;
    auto&& of_const = k.b;
    auto&& value = +s.b;
    auto&& temporary = Bits{1, 2}.b;
}

struct X;
struct Y;
bool never_defined(int X::*a, int Y::*b) { return a == b; }  // error
bool classes_never_defined(X* a, Y* b) { return a == b; }  // error
bool same(int X::*a, int X::*b) { return a == b; }
bool of_virtual(int Base::*a, int Virtual::*b) { return a != b; }  // error
bool of_private(int Base::*a, int Private::*b) { return a == b; }  // error
bool to_private(Base* a, Private* b) { return a == b; }  // error
bool of_two(int Base::*a, int Both::*b) { return a == b; }  // error
bool of_base(int Base::*a, int Left::*b) { return a == b; }
bool to_base(Base* a, Virtual* b) { return a == b; }

template <class T, class U> struct Part;
template <class T, class U> struct Part<T*, U&&> {
    Part(Part<T*, U&&>);  // error
    Part(Part<T*, U&>);
    Part(Part<T*, U&&>&);
    Part(Part<T*, U&&>, int);
};
template <> struct Part<int, char> {
    Part(Part<int, char>);  // error
    Part(Part<char, int>);
};
