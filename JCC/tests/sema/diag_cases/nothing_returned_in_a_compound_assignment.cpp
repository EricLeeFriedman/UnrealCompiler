// A call of a function that returns nothing, as an operand of a compound assignment.
void v();
void k(int x) {
    x += v();  // error
    x -= v();  // error
    x |= v();  // error
    (x ? x : x) *= (void)1;  // error
    x += (v(), 1);
    (void)x;
}
