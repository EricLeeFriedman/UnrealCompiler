// A bool is not incremented or decremented; other numbers are.
void f(int i, bool b, bool c) {
    --i;
    i--;
    --b; // error
    c--; // error
    b++; // error
}
