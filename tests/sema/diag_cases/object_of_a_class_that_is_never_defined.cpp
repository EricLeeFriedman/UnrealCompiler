// An object (or a field) of a class that is declared and never defined is an error.
struct Never;
struct Later;
struct Defined {};
extern Never declared_only;

struct Holder {
    Never* pointer;
    Never& reference;
    static Never static_member;
    Defined fine;
    Never field;        // error
    Never array[2];     // error
};

void parameters(Never p, Never* q, Never& r);
Never returns();

Never global;           // error
Later defined_below = {};

void function() {
    Never local = {};   // error
    Never* ok = nullptr;
    static Never twice; // error
    Defined fine = {};
    extern Never other;
}

struct Later {};

template <class T>
struct Wrapper {
    T member;
    Never never_in_template;
};
