// An unnamed bit-field cannot have a default member initializer.
#define ONE = 1
#define BRACED { 1 }
struct A {
    int a : 1 ONE;
    int : 2 ONE; // error
    int : 0 BRACED; // error
    unsigned int : 0, d : 1 ONE;
    int : 1 ONE, e : 1; // error
    int : 3;
    int f;
};
int run() { return 0; }
struct B {
    int a, [[]] b; // error
    int [[]] c;
    int d [[]], e;
};
