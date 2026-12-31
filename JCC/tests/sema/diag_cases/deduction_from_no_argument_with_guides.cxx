// "X x;" of a class template none of whose guides takes no argument.
template<class T> struct A { A(); A(T); };
template<class T> A(T) -> A<T>;
template<class T> struct B { B(); };
B() -> B<int>;
template<class T> struct C { C(); };
template<class T = int> C(T = T()) -> C<T>;
template<class T> struct D { D(); };
template<class...T> D(T...) -> D<int>;
void f() {
  B b; C c; D d;
  A a; // error
}
