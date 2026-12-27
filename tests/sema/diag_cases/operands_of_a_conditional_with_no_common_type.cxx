// The second and third operands of "?:" that have no type in common, or that each become the other ([expr.cond]).
struct A {
    int x;
};
struct B {
    int y;
};
struct ToInt {
    operator int() const;
};
struct FromInt {
    FromInt(int);
    operator int() const;
};
struct ToPointer {
    operator int*() const;
    explicit operator bool() const;
};
struct ToA {
    operator A&();
};
struct AlsoToA {
    operator A() const;
    operator const A&() const;
};
struct Derived : A {};
enum class Scoped { one };
enum Plain { two };
A a;
B b;
ToInt to_int;
FromInt from_int(1);
ToPointer to_pointer;
ToA to_a;
Derived derived;
Scoped scoped;
int i;
long l;
int array[3];
int f(int);
void nothing();
void none(bool c) {
    c ? a : b;                             // error
    c ? a : 1;                             // error
    c ? &a : 1;                            // error
    c ? &a : &b;                           // error
    c ? to_int : &i;                       // error
    c ? to_pointer : 1;                    // error
    c ? to_pointer : &l;                   // error
    c ? to_int : a;                        // error
    c ? from_int : 'x';                    // error
    c ? from_int : i;                      // error
    c ? from_int : 2.5;                    // error
    c ? scoped : 1;                        // error
    c ? scoped : two;                      // error
    c ? a : nothing();                     // error
    c ? nothing() : 1;                     // error
    c ? i : nullptr;                       // error
    c ? a : nullptr;                       // error
    c ? f : &i;                            // error
    c ? &A::x : &B::y;                     // error
    c ? &A::x : &i;                        // error
    c ? const_cast<volatile A&>(a) : A();  // error
    int n = c ? to_pointer : 2;            // error
}
template <class T>
concept Common = requires(bool c, T t) { c ? t : a; };
static_assert(!Common<B> && !Common<int> && !Common<ToInt> && Common<ToA> && Common<Derived>);
void some(bool c) {
    c ? a : to_a;
    c ? derived : a;
    c ? to_int : 1;
    c ? to_int : 2.5;
    c ? to_int : two;
    c ? to_pointer : &i;
    c ? to_pointer : nullptr;
    c ? to_pointer : 0;
    c ? to_pointer : array;
    c ? &a : &derived;
    c ? &A::x : &Derived::x;
    c ? nullptr : 0;
    c ? throw 1 : a;
    c ? nothing() : throw 1;
    c ? static_cast<void*>(&a) : &b;
    c ? f : nullptr;
}
// (An explicit conversion function to a reference is none here: one way alone is left, by Made's constructor.)
struct Unadorned {
    Unadorned();
};
struct Made {
    Made(const Unadorned&);
    explicit operator Unadorned&() const;
};
void one_way(bool c, Made m, Unadorned p) { c ? m : p; }
