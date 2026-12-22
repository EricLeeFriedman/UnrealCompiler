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
