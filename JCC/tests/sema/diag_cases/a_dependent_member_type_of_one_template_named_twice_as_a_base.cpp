// "A<E, X>::type" and "A<E, Y>::type" are whatever each specialization has, not the class one specialization declares
// by that name (boost::wrapexcept).
template <class E, class B, int I = 2> struct add_base;
template <class E, class B> struct add_base<E, B, 1> { struct type {}; };
template <class E, class B> struct add_base<E, B, 2> { typedef B type; };
struct X { int x; };
struct Y { int y; };
template <class E> struct wrap : public add_base<E, X>::type, public add_base<E, Y>::type {};
struct A {};
int f() {
    wrap<A> a;
    a.x = 1;
    a.y = 2;
    return a.x + a.y;
}

namespace n { struct B {}; }
struct C : n::B, n::B {};  // error
