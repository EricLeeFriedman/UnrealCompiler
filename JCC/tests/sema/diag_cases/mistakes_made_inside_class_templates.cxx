// A type where a value belongs, a variable as a scope, overrides, void members and a function's own name as a type.
struct B {
    virtual void f() {}
    virtual int activate();
};
struct C { virtual C& self(); };
template <class T> struct D : B {
    const void f() {}                    // error
    const int activate() override;       // error
};
template <class T> struct E : C { C self() override { return *this; } };  // error
template <class T> struct G : B { void f() override {} static void f(int); };
template <class T> struct V {
    static const void n = 1;             // error
    void x;                              // error
    void* p;
    static void h(int);
};
struct Own { void g(int, g); };          // error
struct Op { void operator*=(o &o); };    // error
float later(b *a, int *&b);              // error
struct Fine { void walk(void (*visit)(int), int n = sizeof(&Fine::walk)); };
struct Held { int handle; };
template <class T> void w(Held s) { s::handle = 0; }  // error
template <class T> void u(T a) {
    a = T;                               // error
}
template <class T> T r() { return T; }   // error
struct N { int buffer[nullptr]; };       // error
// A member looked for in a type, and an attribute's word, whatever a variable of the file is called.
int value, gnu;
template <class T> struct Found { typename T::value::type x; };
template <class T> void look(T t) { typename T::value::type z; (void)z; (void)t; }
[[gnu::always_inline]] inline void attributed() {}
// A variable made from itself is no function.
struct Itself { Itself(const Itself&); };
Itself itself(itself);
int number(number);
