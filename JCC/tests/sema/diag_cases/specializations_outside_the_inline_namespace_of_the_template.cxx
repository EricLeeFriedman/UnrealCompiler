// All valid: a template of an inline namespace may be specialized in any namespace around it.
namespace has_inline_namespaces {
  inline namespace inner {
    template<class T> void f(T&);
    template<class T> struct X0 { struct MemberClass; void mem_func(); template<typename U> struct MemberClassTemplate; template<typename U> void mem_func_template(U&); static int value; };
    template<class T> constexpr int vt = 1; template<class T> struct P { static constexpr int n = 0; };
  }
  struct X1; struct X2;
  template<> void f(X1&);
  template<> void f<X2>(X2&);
  template<> struct X0<X1> { };
  template<> struct X0<X2>::MemberClass { };
  template<> void X0<X2>::mem_func();
  template<> template<typename T> struct X0<X2>::MemberClassTemplate { };
  template<> template<typename T> void X0<X2>::mem_func_template(T&) { }
  template<> int X0<X2>::value = 12;
  template<> constexpr int vt<int> = 3;
  template<class T> struct P<T*> { static constexpr int n = 1; };
  static_assert(P<int*>::n == 1 && vt<int> == 3 && vt<char> == 1);
}
struct X3; struct X4;
template<> void has_inline_namespaces::f(X3&);
template<> void has_inline_namespaces::f<X4>(X4&);
template<> struct has_inline_namespaces::X0<X3> { };
template<> struct has_inline_namespaces::X0<X4>::MemberClass { };
template<> void has_inline_namespaces::X0<X4>::mem_func();
template<> int has_inline_namespaces::X0<X4>::value = 13;
