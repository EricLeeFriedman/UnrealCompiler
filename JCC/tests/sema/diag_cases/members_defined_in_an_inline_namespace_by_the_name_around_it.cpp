// What an inline namespace declares may be defined in it by the name of the namespace around it.
namespace N { inline namespace v0 {
template <class T> struct C { int m(); };
template <class T> int f(T) { return 0; }
struct S { void m(); };
} }
namespace N { inline namespace v0 {
template <class T> struct N::C<T*> { int m(); };
template <> int N::f<char>(char) { return 1; }
template <> int ::N::C<int>::m() { return 2; }
void N::S::m() {}
} }
namespace M { struct S { void m(); void n(); }; inline namespace v { void M::S::m() {} } } // error
inline namespace K { void M::S::n() {} } // error
