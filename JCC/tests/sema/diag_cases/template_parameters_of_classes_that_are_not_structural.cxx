// A class given as a template argument needs only public members and bases, none of them mutable.
struct A { int x; int data[3]; };
struct B : A { float f; const char* p; };
template <A a> struct Va {};
template <B b> struct Vb {};
template <class T, T v> struct Vt {};
struct P { private: int y = 0; };
template <P v> struct X {};  // error
class Q { int y = 0; };
template <Q v> struct Y {};  // error
struct M { mutable int m; };
template <M v> struct Z {};  // error
struct D : private A {};
template <D v> struct U {};  // error
struct N {};
enum E { first = N{} };  // error
struct Num { constexpr operator int() const { return 2; } };
enum F { second = Num{} };
template <P v[3]> struct Pointer {};
template <P& v, const P* w> struct Names {};
