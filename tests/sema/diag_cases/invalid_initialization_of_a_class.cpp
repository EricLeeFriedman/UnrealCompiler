// A class made by "=" from a value nothing converts to it is an error.
struct A {};
struct B {};
struct FromInt { FromInt(int); };  // plain-data-ok: test input for the compiler, not our code
struct Explicit { explicit Explicit(int); };  // plain-data-ok: test input for the compiler, not our code
struct FromA { FromA(const A&); };  // plain-data-ok: test input for the compiler, not our code
struct Both { operator A() const; };
struct Derived : A {};
struct Agg { int x; };
struct ExplicitInt { explicit operator int() const; };

void valid(int i, A a, B b, Both both, Derived d) {
    A a1 = a;
    A a2 = d;
    FromInt f1 = 1;
    FromInt f2 = 'c';
    FromInt f3 = 2.5;
    Explicit e1(1);
    FromA f4 = a;
    FromA f5 = d;
    A a3 = both;
    A a4 = A();
    Agg g1 = {1};
}

void direct_init(ExplicitInt ei) {
    int j(ei);
    int k = static_cast<int>(ei);
}

void wrong(int i, A a, B b, int* p) {
    A x1 = b;           // error
    A x2 = i;           // error
    FromA x3 = b;       // error
    B x4 = a;           // error
    Explicit x5 = 1;    // error
    FromInt x6 = a;     // error
    FromInt x7 = p;     // error
    Agg x8 = 1;         // error
}
