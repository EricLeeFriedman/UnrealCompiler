// "f()" as a condition, where the f found first returns nothing but takes an argument: the one called is of a namespace that a
// using-directive names.
void f(int);
void g();
namespace N {
bool f();
}
using namespace N;

int conditions() {
    if (f()) return 1;
    if (g()) return 2;  // error
    return !f();
}
