// A function template is given its function's default arguments by its first declaration only.
template <class T> void f(T);
template <class T> void f(T a = T()) {}  // error
template <class T> void g(T a = T());
template <class T> void g(T a) {}
template <class T> void h(T);
template <class T> void h(T*, int b = 0);
template <class T, class U> void h(T, U u = U());
template <class T = int> void i(T);
template <class T> void i(T t) {}
void plain(int);
void plain(int a = 0);
