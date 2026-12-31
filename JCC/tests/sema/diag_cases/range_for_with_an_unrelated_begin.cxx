struct O {};
template <class T> void begin(T (&)[3]);
struct C {}; int* begin(C&); int* end(C&);
template <class T> void a(const T& in) { for (auto&& v : in) {} } // error
void f() { O o; a(o); for (int v : C()) {} }
