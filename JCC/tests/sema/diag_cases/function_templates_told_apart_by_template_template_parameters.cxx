// Function templates that differ in the parameters of a template template parameter are two; those that write the same ones otherwise are one.
typedef int INT;
template <template <class T, T V, INT> class X> void same() {}
template <template <typename U, U, int> class> void same() {}  // error
template <class A, template <A> class X> void outer() {}
template <class B, template <B> class X> void outer() {}  // error
template <template <class T, T*> class X> void pointer() {}
template <template <class T, T> class X> void pointer() {}
template <class A, template <A> class X> void of_outer() {}
template <class A, template <A*> class X> void of_outer() {}
