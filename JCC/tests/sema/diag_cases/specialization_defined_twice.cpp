// One explicit specialization has one definition.
template<class T> void f();
template<> void f<int>() {}
template<> void f<char>() {}
template<> void f<int>() {} // error

struct X { template<int> void g(); };
template<> void X::g<1>() {}
template<> void X::g<2>() {}
template<> void X::g<1>() {} // error

template<class T> struct S { void h(); void h() const; };
template<> void S<int>::h() {}
template<> void S<int>::h() const {}
template<> void S<char>::h() {}

template<class T> void k(T);
template<class T> void k(T*);
template<> void k<int>(int) {}
template<> void k<int>(int*) {}
namespace A { template<class T> void m(T); template<> void m<int>(int) {} }
namespace B { template<class T> void m(T); template<> void m<int>(int) {} }

// (Written alike, each of another template.)
template <class T> int of_two(T) { return 0; }
template <> int of_two(int*) { return 1; }
template <class T> int of_two(T*) { return 2; }
template <> int of_two(int*) { return 3; }
