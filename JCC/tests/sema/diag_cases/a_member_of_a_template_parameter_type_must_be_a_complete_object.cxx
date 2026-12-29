template <class T> struct A { T t; }; // error
struct Never;
A<Never> a;
template <class T> struct X { T member; }; // error
X<void()> x;
struct Later;
template <class T> struct B { T t; };
struct Later {};
B<Later> b;
struct NotYet;
B<NotYet>* only_named;
extern B<NotYet> declared;
B<void (*)()> pointer;
B<int[3]> array;
template <class T> struct W;
template <> struct W<int> {};
B<W<int>> specialized;
