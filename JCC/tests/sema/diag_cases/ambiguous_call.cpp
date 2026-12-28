// A call that two functions fit equally well, by standard conversions alone, is an error.
void f(int, double);
void f(double, int);
void g(long);
void g(short);
void h(char*);
void h(const char*);
struct A {};
struct B : A {};
struct C : B {};
void k(A&);
void k(B&);
void m(int*);
void m(char*);
void n(int);
void n(double);

void valid() {
    f(1, 2.0);
    f(1.0, 2);
    g(1L);
    g(short(1));
    char c = 0;
    h(&c);
    h("x");
    C obj;
    k(obj);
    int i = 0;
    m(&i);
    n(1);
    n(1.5);
    n('a');
}

void wrong() {
    f(1, 2);        // error
    g(1);           // error
    m(0);           // error
    m(nullptr);     // error
}

template <class T>
void in_template(T t) {
    g(1);
}

// Two function templates of which neither is more specialized than the other.
template <class T, class U> void neither(T*, U) {}
template <class T, class U> void neither(T, U*) {}
template <class T> void ordered(T) {}
template <class T> void ordered(T*) {}
template <class T> void qualified(T*) {}
template <class T> void qualified(const T*) {}
template <class T> void second(T, int) {}
template <class T> void second(int, T) {}

void templates(int* ip, const int* cp) {
    neither(ip, 1);
    neither(1, ip);
    neither(ip, ip);    // error
    ordered(ip);
    qualified(ip);
    qualified(cp);
    second(1L, 1);
    second(1, 1L);
    second(1, 1);       // error
}

// Two function templates, each the better one for a different argument.
template <class T, class U> void crossed(T&, const U&) {}
template <class T, class U> void crossed(const T&, U&) {}
template <class T, class U> void one_better(T&, const U&) {}
template <class T, class U> void one_better(const T&, const U&) {}

void crossed_templates(int i, const int c) {
    crossed(i, i);      // error
    crossed(i, c);
    crossed(c, i);
    one_better(i, i);
    one_better(c, i);
}

// A function and a function template, each the better one for a different argument.
void mixed(void*, int);
template <class T> void mixed(T*, long) {}

void crossed_mixed(int* ip, void* vp, int i) {
    mixed(ip, i);       // error
    mixed(ip, 1L);
    mixed(vp, i);
}

// Of two templates, the one whose value parameter's type is written out rather than another parameter is the better.
template <class T, T V> long value_of(int (*)[V], T (*)[V]);
template <class T, int V> int value_of(int (*)[V], T (*)[V]);
struct Class {
    void member();
};
template <class C, void (C::*F)()> void matched();
template <class Any, Any V> void matched();

void typed_values() {
    value_of<int, 2>(0, 0);
    matched<Class, &Class::member>();
}
