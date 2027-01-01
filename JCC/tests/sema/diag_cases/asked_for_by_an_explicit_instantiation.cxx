// flags: --messages
// An error in a body that an explicit instantiation asks for was asked for there, not where something else was.
struct Plain { int a; void f(); };
template <class T> void stat3() { T::f(); } // error
template void stat3<Plain>(); // asked
template <class T> struct Shared { void f(T t) { t.none(); } };  // error
template <class T> void each(Shared<T>& s) { s.f(T{}); }  // asked
template void each(Shared<int>&);  // asked
