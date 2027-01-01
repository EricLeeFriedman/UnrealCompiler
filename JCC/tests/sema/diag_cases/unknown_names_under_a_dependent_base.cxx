// A name nothing declares, in a template whose base depends on its parameters: clang for this target says so at once in a
// lambda of a static member function, and in an instance. Elsewhere the base might still have it.
template <class T> struct B { int Have; };
template <class T> struct N : B<T> {
    static void s1() { auto a = [] { int i = N1; }; } // error
    static void s2() { auto a = [=] { int i; i = N2; }; } // error
    void m1() { auto a = [] { int i = N3; }; }
    void m2() { auto a = [this] { int i = N4; }; }
    static void s3() { int i = N5; }
    int f = N6;
};
template <class T> struct Used : B<T> {
    void g() { float f = Gone; } // error
    void k() { float v = Have + Also; } // error
    void found() { int i = Have + Later; }
    static const int Later = 1;
};
void use(Used<char> n) { n.g(); n.k(); n.found(); }
