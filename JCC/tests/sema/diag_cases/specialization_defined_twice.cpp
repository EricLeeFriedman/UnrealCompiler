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

// (Operators: their arguments come after what they are the operator of.)
struct Called {
    template <class T> int operator()() { return 0; }
    template <class T> int operator[](int) { return 0; }
    template <class T> int operator<(T) { return 0; }
    template <class T> int operator+(T) { return 0; }
};
template <> int Called::operator()<int>() { return 1; }
template <> int Called::operator()<char>() { return 2; }
template <> int Called::operator[]<int>(int) { return 1; }
template <> int Called::operator[]<char>(int) { return 2; }
template <> int Called::operator< <int>(int) { return 1; }
template <> int Called::operator< <char>(char) { return 1; }
template <> int Called::operator+<int>(int) { return 1; }
template <> int Called::operator+<char>(char) { return 1; }
template <> int Called::operator()<int>() { return 3; }  // error

// Arguments that are long and differ at their end, or hold "<" and ">" in parentheses.
template<class... T> struct List {};
template<class T> void r();
template<> void r<List<List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<char>>>() {}
template<> void r<List<List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<int>, List<long>>>() {}
template<int N> void n();
template<> void n<(1 < 2)>() {}
template<> void n<(1 > 2)>() {}
template<> void n<(1 > 2)>() {} // error
