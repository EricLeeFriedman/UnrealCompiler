struct A { typedef int t; };
template <class T> struct S { typename t a; }; // error
