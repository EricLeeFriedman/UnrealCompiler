// At most one member of a union has a default member initializer, counting those of its unnamed unions.
#define ZERO = 0
#define ONE = 1
union A {
    int x ZERO;
    float f; // no initializer
};
union B {
    int x ZERO;
    union {
        int z;
        int y ONE; // error
    };
};
union C {
    int x ZERO;
    int y ONE; // error
};
struct S {
    int a ZERO;
    int b ONE;
};
int run() { return 0; }
