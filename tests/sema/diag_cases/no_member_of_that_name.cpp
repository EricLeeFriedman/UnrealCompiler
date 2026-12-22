// A member access to a name the class does not have is an error.
struct Base { int base_field; void base_fn(); static int base_static; };
struct S : Base {
    int field;
    void fn();
    static int sfield;
    enum E { One };
    struct Inner { int in; };
    union { int anon_a; float anon_b; };
    typedef int Alias;
    using Base::base_fn;
};
struct Conv { operator S() const; };
struct Incomplete;

void valid(S s, S* p, S& r, Conv c) {
    s.field = 1;
    p->field = 2;
    r.fn();
    s.base_field = 3;
    s.base_fn();
    s.sfield = 4;
    s.base_static = 5;
    (void) s.One;
    s.anon_a = 6;
    S::Inner i = {};
    i.in = 1;
    p->S::field = 7;
}

void wrong(S s, S* p, S& r) {
    s.missing = 1;      // error
    p->missing();       // error
    r.field2 = 2;       // error
}

template <class T>
void in_template(T t, S s) {
    t.anything();
    s.missing = 1;   // error (S is not dependent)
}
