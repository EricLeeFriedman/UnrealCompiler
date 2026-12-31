// Microsoft's extension: a type parameter's default may name a type that is declared further on, or nowhere where no use asks for it.
template <class T = B> struct A { T t; };
template <class T = Never> struct Unused { T* t; };
template <class T = const E*, class U = T> struct P { U u; };
namespace n {
template <class T = Inner> struct Q { T t; };
struct Inner { char c; };
}
struct B { int x; };
enum E { e };
int f() { A<> a = {{3}}; return a.t.x; }
Unused<int> unused;
P<> p;
static_assert(sizeof(n::Q<>) == 1 && __is_same(decltype(p.u), const E*));
template <class T = missing::X> struct Qualified {};  // error
template <int N = later> struct Number {};  // error
