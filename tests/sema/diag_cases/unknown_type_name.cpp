// A variable, field or parameter whose type is a name declared nowhere.
struct S { int a; };
S ok;
Unknown u; // error
struct T {
    Missing m; // error
    S fine;
};
void f(Gone g, S s) { // error
    point p1; // error
    S local;
}
