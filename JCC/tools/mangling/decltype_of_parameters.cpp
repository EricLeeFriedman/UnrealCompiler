// The names of function templates whose parameter and result types are written with decltype of
// another parameter ("decltype(x())"), a pointer to a function with a trailing result type, and a
// declarator of a function pointer ("auto (*p)() -> R") among the parameters.
float foo();
void bar(float);
float baz(float (*)());
void fred(float (*)(), float);

template <class T> void a(T x, decltype(x()) y) {}
template <class T> auto b(T x) -> decltype(x()) { return x(); }
template <class T> void c(T x, void (*p)(decltype(x()))) {}
template <class T> void d(T x, auto (*p)() -> decltype(x())) {}
template <class T> void e(auto (*p)(T y) -> decltype(y())) {}
template <class T> void f(void (*p)(T x, decltype(x()) y)) {}
template <class T> void g(T x, decltype(x()) y) { static decltype(x()) variable; variable = 0; }

void use_all() {
    a(foo, 0.0f);
    (void)b(foo);
    c(foo, bar);
    d(foo, foo);
    e(baz);
    f(fred);
    g(foo, 0.0f);
}
