void f1();
struct X {
    void f2();
};
namespace N {
void f4(int);
}

struct Y {
    friend void ::f1() {}   // error
    friend void X::f2() {}  // error
    friend void N::f4(int) {}  // error
};

struct Z {
    friend void f1();
    friend void g() {}
};
