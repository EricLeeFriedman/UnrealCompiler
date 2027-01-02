auto int a; // error
register int b; // error
void f(register int x) {
    &x; // error
    auto int y = 0;
    register int z = 0;
    z = y + x;
}
