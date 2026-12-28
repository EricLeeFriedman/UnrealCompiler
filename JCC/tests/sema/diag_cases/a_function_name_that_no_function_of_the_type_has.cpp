// A function's name for a pointer or a reference to a function: an error where no function or template of the name fits.
namespace N {
int Foo(double);
int Bar(double);
int Bar(char);
template <class T> int Baz(T*);
struct S { static int s(double); };
struct Inc;
Inc Ret(int);
}  // namespace N

int (*p1)(int) = N::Foo;     // error
int (*p2)(int) = N::Bar;     // error
int (*p3)(int) = &N::Foo;    // error
int (*p4)(int) = N::Baz;     // error
int (*p5)(int) = N::S::s;    // error

void wrong() {
    int (*q)(int) = N::Foo;  // error
    q = N::Foo;              // error
    q = N::Bar;              // error
    int (&r)(int) = N::Foo;  // error
    void (*v)(int) = N::Ret; // error
}

namespace Under {
int f(int);
int g(double);
}  // namespace Under
namespace Both {
using namespace Under;
int g(long);
inline namespace In {
int h(int);
}
int h(double);
}  // namespace Both
namespace Brought {
using Under::f;
int f(char);
template <class T> int t(T);
int t(char*);
}  // namespace Brought
using namespace Under;
int g(char);
int noexcept_one(int) noexcept;
auto deduced(int x) { return x; }

void valid() {
    int (*a)(int) = Both::f;
    int (*b)(long) = Both::g;
    int (*d)(double) = Both::h;
    int (*i)(float) = Brought::t;
    int (*j)(char*) = &Brought::t;
    double unused = 0;
    int (*k)(double) = g;
    int (*l)(int) = noexcept_one;
    int (*m)(int) = deduced;
    int (&n)(int) = Under::f;
    int (*o)(float*) = N::Baz<float>;
    int (*r)(float*) = N::Baz;
    a = (Under::f);
}
