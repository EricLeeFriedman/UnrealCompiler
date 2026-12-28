// Function templates declared and then defined with other names for their parameters: each pair is one template, so no call is ambiguous.
template<class T> struct Bx {};struct Fs2 { int q; };
template<template<class> class TT> int f1(TT<int>); template<template<class> class ZZ> int f1(ZZ<int>) { return 1; } int b1 = f1(Bx<int>{});
template<template<class> class TT> int f2(TT<int>, int); template<template<class> class ZZ> int f2(ZZ<int>, int f) { return 1; } int b2 = f2(Bx<int>{}, 1);
struct Fr { template<template<class> class TT> friend int f3(TT<int>); }; template<template<class> class ZZ> int f3(ZZ<int>) { return 1; } int b3 = f3(Bx<int>{});
struct Fs { template<class TT> friend int f4(TT, Fs); }; template<class ZZ> int f4(ZZ, Fs) { return 1; } int b4 = f4(1, Fs{});
struct Ft { template<template<class> class TT> friend int f5(TT<int>, Ft); }; template<template<class> class ZZ> int f5(ZZ<int>, Ft) { return 1; } int b5 = f5(Bx<int>{}, Ft{});
struct Fu { template<class U> friend int f6(Bx<U>, Fu); }; template<class V> int f6(Bx<V>, Fu) { return 1; } int b6 = f6(Bx<int>{}, Fu{});
template<template<class> class A, template<class> class B> int f7(A<int>, B<char>); template<template<class> class X, template<class> class Y> int f7(X<int>, Y<char>) { return 7; } int b7 = f7(Bx<int>{}, Bx<char>{});
template<class T> struct By {}; template<template<class...> class A, class... R> int f8(A<R...>, int); template<template<class...> class Q, class... S> int f8(Q<S...>, int) { return 8; } int b8 = f8(Bx<int>{}, 1);
template<template<class> class A> int f9(Bx<A<int>>, long); template<template<class> class C> int f9(Bx<C<int>>, long) { return 9; } int b9 = f9(Bx<By<int>>{}, 1);
template<template<class> class A> struct Tk {}; template<template<class> class A> int g1(Tk<A>, int); template<template<class> class C> int g1(Tk<C>, int) { return 9; } int c1 = g1(Tk<Bx>{}, 1);
template<int N> struct I {}; template<template<int> class A, int M> int g2(A<M>, I<M>); template<template<int> class Z, int K> int g2(Z<K>, I<K>) { return 1; } int c2 = g2(I<2>{}, I<2>{});
template<class T> struct Out { template<class U> struct In {}; template<class U> static int g3(In<U>, U); }; template<class T> template<class V> int Out<T>::g3(In<V>, V) { return 1; } int c3 = Out<int>::g3(Out<int>::In<char>{}, 'c');
template<class T> int g4(typename Out<T>::template In<int>, T); template<class U> int g4(typename Out<U>::template In<int>, U) { return 1; } int c4 = g4<int>(Out<int>::In<int>{}, 1);
template<class T, int N> int g5(T (&)[N + 1], T); template<class U, int M> int g5(U (&)[M + 1], U) { return 1; } int ar[3]; int c5 = g5<int, 2>(ar, 1);
template<class T> int g6(int T::*, T); template<class U> int g6(int U::*, U) { return 1; } int c6 = g6(&Fs2::q, Fs2{});
