// A template parameter written as a function, and a result written with decltype: both are instantiated.
void foo();
template <void F() = foo> void bar() {}
template void bar<>();
template <template <typename> class U> decltype(int()) fun() { return 0; }
template <class T> struct X {};
template int fun<X>();
