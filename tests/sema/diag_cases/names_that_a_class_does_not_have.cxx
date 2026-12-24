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
