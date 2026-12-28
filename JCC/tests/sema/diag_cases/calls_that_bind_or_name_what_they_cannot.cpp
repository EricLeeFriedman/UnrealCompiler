// The function that fits best is chosen before it is asked whether a bit-field can be given to it, and a name of several functions makes
// no "void*" and no "bool".
struct Bits {
    unsigned u : 3;
    int plain;
};
int change(unsigned&);
int change(long);
int read(const unsigned&);
int read(long);
int several(int);
int several(char);
int address(const void*);
int truth(bool);
int either(int (&)(int));
int either(int (*)(char));
int one(int (&)(int));
int one(int (*)(double));

void f(Bits b) {
    change(b.u);  // error
    read(b.u);
    change(b.plain + 0u);
    address(several);   // error
    address(&several);  // error
    truth(several);     // error
    either(several);    // error
    one(several);
}
