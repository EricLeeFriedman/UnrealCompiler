// A variable or field of a class the file never defines is an error; a pointer, a reference, an
// extern declaration, a function's declaration and a defined class are not.
struct Never;
struct Defined { int a; };
struct Later;
struct Later { int b; };
extern Never extern_object;
Never* pointer;
Never& reference_to(Never& n);
Never returns_it();
void takes(Never n);
Defined fine;
Later also_fine;
struct Holder {
    Never* p;
    Defined d;
    static Never member_decl;
};

Never global;           // error
Never array_of[2];      // error
struct Bad {
    Never inside;       // error
};
void local() {
    Never x = {};       // error
    Defined y = {};
    Never* z = nullptr;
    (void) y; (void) z;
}
template <class T> struct Wrap { T value; };
template <class T> void generic() { Never* n; T t; }
