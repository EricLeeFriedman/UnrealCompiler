// flags: -Werror -Wsuggest-override -Wsuggest-destructor-override -Winconsistent-missing-override -Winconsistent-missing-destructor-override -Wnon-virtual-dtor -Wswitch-enum -Wswitch-default -Wcovered-switch-default -Wfloat-equal
// Warnings other projects turn on, each line as clang 20 has it.
struct B { virtual void f(); virtual void g(); virtual ~B(); };
struct D : B { void f(); void g() override; ~D(); };  // error
struct E : B { void f(); ~E(); };  // error
struct F : B { void f() final; ~F() override {} };
struct N { virtual void f(); ~N(); };  // error
struct N2 { virtual void f(); protected: ~N2(); };
struct N3 final { virtual void f(); ~N3(); };
struct N4 : N {};  // error
struct N5 { virtual void f(); virtual ~N5(); };
struct N6 { virtual void f(); };  // error
struct N7 { int x; ~N7(); };
enum K { A, C, G };
void sw(K k, int i) {
    switch (k) { case A: break; default: break; }  // error
    switch (k) { case A: case C: case G: break; default: break; }  // error
    switch (k) { case A: case C: case G: break; }  // error
    switch (k) { case A: case C: break; }  // error
    switch (i) { case 1: break; }  // error
    switch (i) { case 1: break; default: break; }
}
bool eq(float a, float b, double d, int i) {
    bool r = a == b;  // error
    r = a != 0.0;
    r = a == 0.5f;
    r = a == 0.1;
    r = a == a;
    r = d == i;  // error
    r = i == i;
    r = d == 0;  // error
    r = d == -1.0;  // error
    r = (d) == 1.0;
    r = d == 1e10;
    r = d == 1e-3;  // error
    r = d < 0.1;
    r = d == 1e22;
    r = d == 1e23;  // error
    r = d == 1.0L;
    return r;
}
enum __attribute__((flag_enum)) Flags { One = 1, Two = 2 };
int flags(Flags f) { switch (f) { case One: case Two: return 1; default: return 2; } }
