// An explicit specialization of a function template is defined once.
template <typename T> void ft(T) {}
template <> void ft(int) {}
template <> void ft(int) {}  // error
template <> void ft(char) {}
template <> void ft<long>(long);
template <> void ft<long>(long) {}
template <typename T> void fu(T) {}
template <> void fu(int);
template <> void fu(int) {}
void use() { ft(1); fu(2); }

// Specializations of different types or of different members are not one.
template <class T> struct C { void f(); static int g(); template <class U> void h(U); };
template <> void C<int>::f() {}
template <> void C<char>::f() {}
template <> int C<int>::g() { return 1; }
template <> int C<char>::g() { return 2; }
template <> template <> void C<int>::h(int) {}
template <> template <> void C<int>::h(char) {}
template <class T> void ns(T*) {}
template <> void ns(int*) {}
template <> void ns(char*) {}
template <class T> void ov(T) {}
template <class T> void ov(T, int) {}
template <> void ov(int) {}
template <> void ov(int, int) {}
