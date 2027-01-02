// A default argument is read with the class complete, [class.mem]: a static member declared further down may be called there.
struct X {
    static int stat;
    void a(int d = later_s(2));
    int b(int d = stat + later_s(2)) const { return d; }
    static void c(int d = later_s(2));
    void e(int d = later_s("two"));  // error
    static int later_s(int v);
    int m;
};
void t(X x) {
    x.a();
    x.b();
    X::c();
}
