// A template's member, too, is first declared by its own name; an explicit specialization may name it.
namespace N { template<class T> struct B; }
template<class T> struct S0 { struct S1; enum class E1; };
template<class T> struct N::B;        // error
template<class T> struct S0<T>::S1;   // error
template<class T> enum class S0<T>::E1;  // error

template<class T> struct A { template<class U> struct M; struct B; enum class E; struct C; };
template<> struct A<int>::B;
template<> template<class U> struct A<int>::M;
template<> enum class A<int>::E;
template struct A<char>;
template<class T> struct D { friend struct A<T>::C; };
template<class T> struct N::B<T*>;
