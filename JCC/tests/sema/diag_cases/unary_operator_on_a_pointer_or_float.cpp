// "~" of a floating-point number or a pointer, and "-" of a pointer, are errors.
template <typename T>
void f(int i, float x, bool b, int* pi, T* pt) {
    (void)~i;
    (void)~x; // error
    (void)~b;
    (void)~pi; // error
    (void)~pt; // error
    (void)-x;
    (void)-pi; // error
    (void)+pi;
}
