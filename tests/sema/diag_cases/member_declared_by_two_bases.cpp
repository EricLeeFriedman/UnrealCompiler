// A member of an object that two unrelated bases both declare is ambiguous; one the class declares itself, or one base hides, or a base inherits twice, is not.
struct A { void f(int); int x; static int s; int only_a; };
struct B { void f(); int x; static int s; };
struct C : A, B { void f(char); };
struct Chain : A { int x; };
struct Hide : Chain, B {};
struct AA : A {};
struct AB : A, B {};
struct Alone : A {};

void valid(C c, Chain k, Alone a, AB ab) {
    c.f('a');
    c.only_a = 1;
    k.x = 1;
    a.f(1);
    ab.only_a = 2;
    ab.A::x = 3;
}

void wrong_function(AB ab) { ab.f(10); } // error
void wrong_field(AB ab) { int y = ab.x; (void)y; } // error
void wrong_static(AB ab) { int y = ab.s; (void)y; } // error
void wrong_pointer(AB* ab) { ab->x = 1; } // error
