// A class template's base that is named alone must be declared.
struct Base {}; template <class T> struct Tmpl {};
template <class B> struct D1 : B {};
template <class... Bs> struct D2 : public Bs... {};
template <template <class> class TT, class T> struct D3 : virtual TT<T>, private Base {};
template <class T> struct D5 : decltype(T()) {};
namespace N { struct X {}; } using N::X; template <class T> struct D6 : X {};
template <class T> struct D7 : D6<T>, Tmpl<D7<T>> {};
template <class T> struct O { struct I {}; struct J : I {}; };
template <class T> struct E1 : Missing {}; // error
template <class T> struct E2 : Missing2<T> {}; // error
template <class T> struct E3 : Base, public Missing3 {}; // error
