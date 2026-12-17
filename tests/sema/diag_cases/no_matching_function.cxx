// A call by name that no function of that name can take is an error; where sema cannot tell, it is not.
void f(int);
void g(int, int);
void h(int);
void h(int, int);
struct S {};
void over(long);
void over(S);
void defaulted(int, int = 0);
void variadic(const char*, ...);
void by_ref(const int&);
void by_ptr(const char*);

void valid() {
    f(1);
    f(1.5);
    f('a');
    g(1, 2);
    h(1);
    h(1, 2);
    over(1);
    over(S());
    defaulted(1);
    defaulted(1, 2);
    variadic("x", 1, 2.0);
    by_ref(3);
    by_ptr("text");
    by_ptr(0);
    by_ptr(nullptr);
}

void wrong() {
    f();            // error
    f(1, 2);        // error
    g(1);           // error
    f(S());         // error
    h();            // error
    h(1, 2, 3);     // error
    by_ptr(S());    // error
}

template <class T>
void in_template(T t) {
    f();  // depends on nothing, but a template pattern is not checked
    f(t);
}

void unevaluated() {
    (void) sizeof(f());  // error
}

// "(f)(x)" with a using-declaration in the function: the using-declaration's functions are candidates.
namespace lib { bool probe(float); bool probe(double); }
bool (probe)(int);
bool parenthesized() {
    using lib::probe;
    return (probe)(1.0f);
}
