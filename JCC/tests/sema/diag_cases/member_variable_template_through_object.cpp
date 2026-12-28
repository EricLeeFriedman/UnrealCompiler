// A variable template named through an object, "a.x<int>", where an expression ends after the
// arguments.
struct A {
    template <class U> static constexpr U x = 1;
    static const int y = 2;
};
template <class T> void f() {
    A a;
    A *p = &a;
    (void)a.x<T>;
    (void)(p->x<T>);
}
void g() {
    A a;
    int v = a.x<int>;
    (void)v;
}
