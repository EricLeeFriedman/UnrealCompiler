struct B {
    int c;
    typedef int t;
    struct n {};
};
struct D : B {
    using typename B::c; // error
};
struct E : B {
    using typename B::t;
    using typename B::n;
};
