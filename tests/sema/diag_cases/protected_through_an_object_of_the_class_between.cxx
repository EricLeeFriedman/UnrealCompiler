// What a protected base makes protected is used only in objects of the class whose code it is, or of one derived from it: also by a friend.
struct Pointee { int x; };
struct Base { int x; static int one; void f(); operator int() const; int operator+(int); Pointee* operator->(); protected: int own; };
struct Between : protected Base { protected: int between; };
struct Derived : Between {
    void member(Between& b, Derived& d, Base& base) {
        b.x; // error
        b.f(); // error
        b + 1; // error
        int i = b; // error
        b->x = 1; // error
        b.between; // error
        base.own; // error
        b.one;
        d.x;
        d.f();
        d + 1;
        d->x = 1;
        d.own;
        d.between;
        this->Between::x;
        Between::f();
        static_cast<Between&>(base);
        Base& up = b;
    }
    static void of_class(Between& b, Derived& d) {
        // (cl.exe takes these in a static member function.)
        b.x;
        b.f();
        b + 1;
        b.between; // error
        d.between;
        (void)&Between::between;
    }
    friend void friendly(Derived& d, Between& b, Base& base);
};
void friendly(Derived& d, Between& b, Base& base) {
    d.x;
    d.f();
    d + 1;
    d.Base::x;
    Base& up = d;
    static_cast<Derived&>(base);
    b.x; // error
    b.between; // error
}
class Private : Base {};
void outside(Private p) {
    p->x = 1; // error
}
