// "__unaligned int y;" at the start of a statement declares a local.
void f(void) {
    __unaligned int y;
    y = 3;
    __unaligned int z = 1;
    z++;
}
