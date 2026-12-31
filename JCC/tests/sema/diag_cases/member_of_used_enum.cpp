// A member that an enum named through a using-declaration does not have.
namespace U {
enum class E { a };
}
using U::E;
struct O { int AsNumber; };
int f(int v) {
    E e = E::a;
    static_cast<void>(e);
    return E::AsNumber(v);  // error
}
