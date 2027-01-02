// "friend void X::f();" in a class that may not name "f".
class X { void f(); friend class C; };
class Y { void f(); };
struct Z { void f(); };
class B {
    friend void Y::f(); // error
    friend void Z::f();
};
class C { friend void X::f(); };
