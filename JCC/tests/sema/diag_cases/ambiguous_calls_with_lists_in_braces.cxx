// Calls that two functions take equally well, given a list in braces, and values that narrow
// inside doubled braces.
namespace std {
using size_t = decltype(sizeof(0));
template <class E> class initializer_list {
    const E* first;
    const E* last;

public:
    constexpr initializer_list() noexcept : first(nullptr), last(nullptr) {}
};
}  // namespace std

struct One { int a; };
struct Two { int a; int b; };
struct Derived : One { int z; };
struct FromInt { FromInt(int); };
struct Defaulted { Defaulted(); };
struct Explicit { explicit Explicit(int); };
int i;
double d;

void a(Derived); void a(FromInt);
void b(const One (&)[2]); void b(Defaulted);
void c(const One (&)[2]); void c(Two);
void e(Derived); void e(Two);
void f(const One (&)[2]); void f(Derived);
void g(Derived); void g(Explicit);
void h(Two); void h(int);

void calls() {
    a({{i}});  // error
    a({i});  // error
    b({});  // error
    c({});  // error
    c({1, 2});
    e({{i}, i});  // error
    f({{i}, {i}});  // error
    f({{i}, {i}, {i}});  // error
    g({{i}, i});
    h({i});
    h({});
}

struct Numbers { Numbers(std::initializer_list<int>); };
Numbers n1{d};  // error
Numbers n2{{d}};  // error
Numbers n3{{{d}}};  // error
Numbers n4({{d}});  // error
Numbers n5({d});  // error
Numbers n6({{i}, {i}});
Numbers n7{{{i}, {1}}};
void take(Numbers&&); void take(const char*);
void lists() {
    take({{i}});
    take({{d}});  // error
    Numbers m{{{d}}};  // error
    Numbers k{{{i}}};
}
