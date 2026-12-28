// An object that a constructor of the class wanted and a conversion function of its own class make alike.
struct Y;
struct Q {
    operator Y() const;
};
struct Y {
    Y();
    Y(const Y&);
    Y(const Q&);
};
struct W;
struct X {
    operator W&() const;
};
struct W {
    W();
    W(const W&);
    W(const X&);
};
struct Z;
struct R {
    operator Z();
};
struct Z {
    Z();
    Z(const Z&);
    Z(const R&);
};
struct V : Y {
    V& operator=(const Q&);
};
void by_value(Y);
void by_reference(const Y&);
void by_rvalue(Y&&);
void refers(const W&);
void takes(const Z&);
void uses(Q q, Y& y, X x, W& w, R r, Z& z, V& v) {
    by_value(q);           // error
    by_reference(q);       // error
    by_rvalue(q);          // error
    const Y& a = q;        // error
    Y&& b = q;             // error
    y = q;                 // error
    by_value(Y(q));
    Y c(q);
    refers(x);
    const W& d = x;
    w = x;
    takes(r);
    z = r;
    v = q;
}
