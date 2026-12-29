template <class T> void sorted(T) {}
template <class T> void kept(T) {}
template <class T> void early(T) {}
template <class T> int measured(T) { return 0; }
template <class T> void overloaded(T) {}
template <class T> void overloaded(T*) {}
template <> void early<char>(char) {}
template <> void kept<int>(int);
struct M { template <class T> void f(T) {} template <class T> void g(T) {} };
template <> void M::g<int>(int) {}
template <class T> struct X { void f(); void h(); void k(int); void k(char); };
void use(X<int> x, M m) {
    sorted(1);
    kept(1);
    early('a');
    sorted(&m);
    (void)sizeof(measured(1));
    overloaded(1);
    m.f(1);
    m.g(1);
    x.f();
    x.k(1);
}
template <> void sorted<int>(int) {} // error
template <> void sorted<char>(char) {}
template <> void kept<int>(int) {}
template <> int measured<int>(int) { return 1; }
template <> void overloaded<int>(int*) {}
template <> void M::f<int>(int) {} // error
template <> void X<int>::f() {} // error
template <> void X<int>::h() {}
template <> void X<char>::f() {}
template <> void X<int>::k(char) {}

template <class T> int asked(T) { return 1; }
decltype(asked(1)) of_type;
bool of_noexcept = noexcept(asked(1));
void discarded() { if constexpr (false) asked(1); }
template <> int asked<int>(int) { return 2; }
template <class T> struct Y { static int s(); };
template <> int Y<int>::s();
int from_member = Y<int>::s();
template <> int Y<int>::s() { return 1; }
