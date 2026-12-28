// Templates with a template template parameter beside others, chosen as clang 20 does: one given a template with a pack for a parameter
// that is no pack comes after one that is not, whether they can be ordered or not; and of partial specializations it is taken only where
// the arguments of the template itself are given that way too.
template <int> struct Is {};
template<class...> struct Tup {}; template<class,class> struct Two {}; template<class> struct One {}; template<class,class=int> struct Def {}; 
template<class> struct A { static const int v=0; };
template<template<class,class> class TT,class T,class U> struct A<TT<T,U>> { static const int v=1; };
template<class T,class...X> struct A<Tup<T,X...>> { static const int v=2; };
Is<2> *x1 = (Is<A<Tup<int,char>>::v> *)nullptr;
Is<1> *x2 = (Is<A<Two<int,char>>::v> *)nullptr;
template<class> struct A2 { static const int v=0; };
template<template<class,class...> class TT,class T,class U> struct A2<TT<T,U>> { static const int v=1; };
template<class T,class...X> struct A2<Tup<T,X...>> { static const int v=2; };
Is<2> *x3 = (Is<A2<Tup<int,char>>::v> *)nullptr;
Is<1> *x4 = (Is<A2<Two<int,char>>::v> *)nullptr;
template<int N> struct Tag { static const int v=N; };
template<template<class,class> class TT,class T,class U> Tag<1> f(TT<T,U>);
template<class T,class...X> Tag<2> f(Tup<T,X...>);
Is<2> *x5 = (Is<decltype(f(Tup<int,char>()))::v> *)nullptr;
template<class> struct B { static const int v=0; };
template<template<class,class...> class TT,class T> struct B<TT<T>> { static const int v=1; };
template<class T,class...X> struct B<Tup<T,X...>> { static const int v=2; };
Is<2> *x6 = (Is<B<Tup<int>>::v> *)nullptr;
template<class> struct C { static const int v=0; };
template<template<class> class TT,class T> struct C<TT<T>> { static const int v=1; };
template<template<class...> class TT,class T> struct C<TT<T>> { static const int v=2; };
Is<1> *x7 = (Is<C<One<int>>::v> *)nullptr;
Is<2> *x8 = (Is<C<Tup<int>>::v> *)nullptr;
template<template<class> class TT,class T> Tag<1> g(TT<T>);
template<template<class...> class TT,class T> Tag<2> g(TT<T>);
Is<1> *x9 = (Is<decltype(g(One<int>()))::v> *)nullptr;
Is<2> *x10 = (Is<decltype(g(Tup<int>()))::v> *)nullptr;
template<class> struct E { static const int v=0; };
template<template<class> class TT,class T> struct E<TT<T>> { static const int v=1; };
template<class T,class U,class...X> struct E<Tup<T,U,X...>> { static const int v=2; };
Is<0> *x11 = (Is<E<Tup<int>>::v> *)nullptr;
Is<1> *x12 = (Is<E<One<int>>::v> *)nullptr;
Is<1> *x13 = (Is<E<Def<int>>::v> *)nullptr;
template<template<class> class> struct R { static const int v=0; };
template<> struct R<Tup> { static const int v=3; };
Is<3> *x14 = (Is<R<Tup>::v> *)nullptr;
template<template<class> class TT, class T> struct S { static const int v=0; };
template<template<class> class TT, class T> struct S<TT,T*> { static const int v=1; };
Is<1> *x15 = (Is<S<Tup,int*>::v> *)nullptr;
Is<1> *x16 = (Is<S<One,int*>::v> *)nullptr;
Is<0> *y = (Is<S<Tup, int *>::v> *)nullptr;  // error
