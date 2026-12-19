// "--b" and "b--" of a bool are errors; "++b" and decrementing other numbers are not diagnosed here.
void f(int i, bool b, bool c) {
    --i;
    i--;
    --b; // error
    c--; // error
    b++;
}
