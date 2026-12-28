// A default template argument naming an array of "sizeof(T) - 5" elements (more than an address space holds) fails to substitute: that overload is not a candidate.
template <class T> int foo(T);
template <class T, class U = T[sizeof(T) - 5]> int foo(T, U* = 0);
int i = foo(123);
template <class T, class = T[sizeof(T) - 5]> int bar(T);
template <class T> int bar(T, int = 0);
int j = bar(1);
