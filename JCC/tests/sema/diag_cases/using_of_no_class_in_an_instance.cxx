// A using-declaration in a class template names a member of what is no class in this use of it.
struct S {
    void x();
    static int y;
};
enum class E { x };
template <class T> T* make(T*);
template <class T> struct A { using T::x; };  // error
template <class T> struct B : S { using T::x; };  // error
template <class T> struct C : S { using decltype(T())::x; };  // error
template <class T> struct D : S { using decltype(*(T*)0)::x; };  // error
template <class T> struct F : S { using typename T::x; };  // error
A<int> a;
B<S*> b;
C<int> c;
D<S> d;
F<int> f;
template <class T> struct G : T { using T::x; };
template <class T> struct H : S { using decltype(T())::x; using S::y; };
template <class T> struct I { using T::x; };
template <class T> struct J : T { using decltype(*make((int*)0), T())::x; };
template <class... T> struct K : T... { using T::x...; };
G<S> g;
H<S> h;
I<E> i;
J<S> j;
K<S> k;
template <class T> struct Never { using decltype(*(T*)0)::x; };
