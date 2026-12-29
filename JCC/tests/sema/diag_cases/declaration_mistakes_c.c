// Mistakes of form in C.
int q;
void choose(void) {
    _Generic(q, int: 0, default: 1);
    _Generic(q); // error
    _Generic(q, default: 0, default: 1); // error
}
