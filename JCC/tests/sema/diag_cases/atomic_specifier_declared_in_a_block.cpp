// "_Atomic(T) x;" as a statement is a declaration.
void valid() {
    _Atomic(float) x = 2.0f;
    _Atomic(int) y = {};
    (void)x;
    (void)y;
}

void wrong() {
    int z = undeclared_name;   // error
}
