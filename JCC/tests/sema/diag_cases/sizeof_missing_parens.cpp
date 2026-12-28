// "sizeof int" and "alignof int": reported, and read as the type.
void f() {
    unsigned a = sizeof int; // error
    unsigned b = alignof long; // error
    unsigned c = sizeof(int);
}
