// "extern" on a member function, and a subscript of an array of a class that is never defined.
struct A {
    extern void f();  // error
    friend void g();
};
extern "C" struct B b[1];
void h() { b[0]; }  // error
