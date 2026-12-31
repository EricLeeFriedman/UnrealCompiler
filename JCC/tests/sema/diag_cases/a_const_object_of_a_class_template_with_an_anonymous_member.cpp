// A const object of a class template needs a value where an anonymous member of the class gives
// it none, as one of a class that is no template does.
template<class T> struct A { union { int i; float f; }; };
const A<int> a;  // error
template<class T> struct S { struct { T x; }; };
const S<int> s;  // error
template<class T> void g() { const A<T> l; }  // error
void h() { g<int>(); }
struct O { template<class T> struct In { union { T i; }; }; };
const O::In<int> o;  // error
const A<int> b = {};
