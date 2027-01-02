// An object made by a constructor that none of the class's can take is an error; an aggregate, what depends on a
// template's parameter and a copy-initialization (conversion functions) are not reported.
struct Agg { int a; int b; };
struct One { One(int); };
struct Two { Two(int, int); };
struct Init { Init(int, double = 1.0); };
struct Expl { explicit Expl(int); };
struct Conv { operator One() const; };
struct Base { Base(int); };
struct Derived : Base { using Base::Base; };

void valid() {
    Agg a1(1, 2);
    Agg a2{1, 2};
    One o1(1);
    One o2{1};
    One o3 = 1;
    One o4('c');
    Two t2(1, 2);
    Init i1(1);
    Init i2(1, 2);
    Expl e1(1);
    Conv c;
    One from_conv(c);
    One from_conv_copy = c;
    One made = One(1);
    Derived d(3);
    (void) One(2);
    (void) new One(1);
}

void wrong() {
    One o1(1, 2);              // error
    One o2("x");               // error
    Two t1(1);                 // error
    Two t3(1, 2, 3);           // error
    Init i3(1, 2, 3);          // error
    One made = One(1, 2);      // error
    (void) Two(1);             // error
    (void) new One(1, 2);      // error
}

template <class T>
void in_template() {
    One o(1, 2);            // error
    T t(1, 2, 3);
}

// An argument of a class may convert to what a constructor takes, by a conversion function: not reported, but one of a class with none.
struct Box { Box(); Box(const Box&); };
struct Bounds { operator Box() const; };
struct Other {};
void class_arguments(Bounds b, Other o) {
    Box from_conversion(b);
    Box a = Box(b);
    One from_other(o);    // error
}
