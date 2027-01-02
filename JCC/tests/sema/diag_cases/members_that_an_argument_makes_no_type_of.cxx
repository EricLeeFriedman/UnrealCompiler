// The types of a class's members are made with the class: a parameter of void, a function that returns an array, a pointer to a
// reference are an error there, in functions nobody calls too.
template <class T> struct Parameter { void f(T); }; // error
Parameter<int> p1;
Parameter<void> p2;
template <class T> struct Pointer { void (*f)(int, T); }; // error
Pointer<int> f1;
Pointer<void> f2;
template <class T> struct Result { T f(); }; // error
Result<void> r1;
Result<int[3]> r2;
template <class T> struct Reference { int f(T& t); }; // error
Reference<int&> t1;
Reference<void> t2;
template <class T> struct Nested { union { int a; void (*b)(T); }; }; // error
Nested<char> n1;
Nested<void> n2;
template <class... T> struct Pack { void (*f)(T...); }; // error
Pack<> k1;
Pack<int, char> k2;
Pack<int, void> k3;
// The body of a member template and the members of a nested class wait for their own use.
template <class T> struct Waits {
    template <class U> void f(U u) { T t; }
    struct In { T& r; };
};
Waits<void> w;
// Two functions of one name that take the same with these arguments.
template <class T, class U> struct Alike {
    void g(T);
    void g(U); // error
    int h(T) const;
    int h(U);
    static void s(T*);
    static void s(U&);
};
Alike<int, char> a1;
Alike<int, int> a2;
template <class T> struct Forwards {
    void take(T&);
    void take(T&&); // error
};
Forwards<int> o1;
Forwards<int&> o2;
// Members told apart by a constraint, or templates, may take the same.
template <class T> struct Constrained {
    void g(T) requires(sizeof(T) > 1);
    void g(int);
    template <class U> void t(U);
    template <class... U> void t(U...);
};
Constrained<int> c;
// (Versions for different processors, and functions that "enable_if" tells apart, are declared alike.)
template <class T> struct Versions {
    __attribute__((target("sse4.2"))) int f(int) { return 0; }
    __attribute__((target("default"))) int f(int) { return 1; }
    int g(T n) __attribute__((enable_if(n == 1, ""))) { return 0; }
    int g(T n) __attribute__((enable_if(n == 2, ""))) { return 1; }
};
int versions() { Versions<int> v; return v.g(1); }
