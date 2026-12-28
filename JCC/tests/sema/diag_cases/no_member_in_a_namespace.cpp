namespace Y {
void f2();
namespace Z { int inner; }
}
void g() {
    Y::f2();
    Y::Z::inner = 1;
    Y::f1();  // error
    Y::Z::missing = 2;  // error
}
namespace W { int there; }
using W::there;
using W::gone;  // error
struct Base { int have; };
struct Derived : Base {
    using Base::have;
    using Base::lost;  // error
};
