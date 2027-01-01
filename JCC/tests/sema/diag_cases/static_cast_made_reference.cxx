// A static_cast to a reference of a class makes a temporary from a value that is no class: an error where no constructor takes it.
struct Nothing {};
struct FromInt { FromInt(int); };
struct FromPointer { FromPointer(void *); };
enum Colour { red };

void f(int i, int *p, Colour c) {
    static_cast<Nothing &&>(i); // error
    static_cast<const Nothing &>(i); // error
    static_cast<Nothing &&>(p); // error
    static_cast<FromInt &&>(i);
    static_cast<const FromInt &>(c);
    static_cast<const FromPointer &>(p);
    static_cast<FromInt &&>(2);
}
