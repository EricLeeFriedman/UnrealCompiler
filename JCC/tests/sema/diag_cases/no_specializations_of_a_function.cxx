// A function template that says it may have no specialization.
template <class T> [[clang::no_specializations]] void f() {}
template <class T> void g() {}
template <class T> void h(T) {}
template <class T> [[clang::no_specializations]] void h(T*) {}
template <> void f<int>() {}  // error
template <> void g<int>() {}
template <> void h(int) {}
template void f<char>();
