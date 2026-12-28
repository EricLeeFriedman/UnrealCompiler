// A member name found in two base subobjects of the class, [class.member.lookup].
struct A {
    int a;
    static int s;
    static void sf(int);
    static void sf(double);
    void f();
};
struct B : A { int d; int only_b; };
struct C : A { int d; int c; };
struct D : B, C {
    int own;
    void test();
};
void outside(D d) {
    d.a = 1;        // error
    d.s = 1;
    d.d = 1;        // error
    d.f();          // error
    d.sf(0);
    d.B::a = 1;
    d.own = d.only_b + d.c;
    static_cast<B&>(d).f();
}
void D::test() {
    a;              // error
    a = 1;          // error
    (void)s;
    d;              // error
    this->d = 1;    // error
    f();            // error
    sf(0);
    B::a = C::a;
    C::f();
    own = only_b + c;
    int d = 0;
    d = 1;
}

// A virtual base is one subobject, and hidden by a class that has it and declares the name again.
struct V { int x; int f(); int y; };
struct L : virtual V { int x; int f(); };
struct R : virtual V { };
struct W { int y; };
struct LR : L, R {
    void test() { x = 1; f(); y = 2; }
};
struct LRW : LR, W {
    void test() {
        x = 1;
        y = 2;      // error
    }
};
struct Lone : virtual V { };
struct Both : virtual V, Lone { void test() { x = 1; f(); y = 2; } };

// One static function brought in by two using-declarations is one; one that is not static is of two objects.
struct U { static void s(); void m(); };
struct U1 : virtual U { using U::s; using U::m; };
struct U2 : virtual U { using U::s; using U::m; };
struct U12 : U1, U2 {
    void test() {
        s();
        m();        // error
    }
};

// The class's own using-declaration says which.
struct Said : B, C {
    using B::d;
    void test() { d = 1; }
};

// In a template's instances.
template <class T> struct Base { void f(); int m; };
template <class T> struct Left : Base<T> { };
template <class T> struct Right : Base<T> { };
template <class T> struct Derived : Left<T>, Right<T> {
    void one() { Left<T>::f(); this->Right<T>::m = 1; }
    void two() { this->f(); }   // error
};
void instances(Derived<int> d) { d.one(); d.two(); }

// A name used alone in a template is bound there: the base that depends on a parameter is not looked in.
struct Known { void m() {} };
template <class T> struct Mixed : Base<T>, Known {
    void test() { m(); }
};
void bound(Mixed<int> d) { d.test(); }

// A local class, a lambda, and a member of the class around.
struct Around : B, C {
    int around;
    void test() {
        auto l = [this] { return around + only_b + c; };
        auto bad = [this] { return a; };    // error
        l(); bad();
    }
};
