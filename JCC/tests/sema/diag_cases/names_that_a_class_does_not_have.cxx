// "C::name" where neither the class nor a base of it has the name.
struct A { int x; };
struct B {
    enum { e = 1 };
    enum class K { a };
    using enum K;
    static int s;
    template<class T> static int t();
    typedef int I;
    struct In { static int q; };
    B();
    union { int u; };
};
struct C : B {
    C();
    void g() { B::B::s = 1; C::B::s = 2; }
    static int later() { return C::after(); }
    static int after();
};
template<class T> struct D : T { static int z; int h() { return D::s + D::e; } };
namespace n { typedef B Alias; }
template<class T> int in_a_template() { return T::nothing; }
enum { P, Q };
struct Alias { using E = decltype(P); using enum E; };
struct OfAlias : Alias {};
int enumerators(OfAlias o) { return Alias::P + OfAlias::Q + o.Q; }

enum class Scoped { a = 3, b };
struct Named { typedef Scoped Other; };
using Again = Named::Other;
typedef enum { Unnamed = 7 } NoName;
struct ByAlias { using enum Again; using enum NoName; };
struct FromIt : ByAlias {};
static_assert((int)ByAlias::b == 4 && ByAlias::Unnamed == 7 && (int)FromIt::a == 3);

int valid() {
    int C::*p = &C::u;
    C c;
    c.*p = 1;
    return B::e + (int)B::a + B::s + B::t<int>() + B::I(3) + B::In::q + D<B>::z + D<B>::s + n::Alias::s + C::B::e + c.C::B::s;
}

int value() { return A::e; } // error
int operand() { return A::e + 1; } // error
void statement() { A::e; } // error
auto pointer = &A::e; // error
int call() { return A::s(); } // error
int of_a_derived_class() { return C::x; } // error
int by_another_name() { return n::Alias::x; } // error
int not_an_enumerator() { return FromIt::c; } // error
