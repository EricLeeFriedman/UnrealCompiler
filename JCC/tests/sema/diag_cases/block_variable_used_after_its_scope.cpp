// A variable declared in a statement header or a block is not found after that statement or block.
void f() {
    int outer = 1;
    for (int i = 0; i < 2; ++i) {
        outer += i;
    }
    i = 3; // error
    if (int b = 0; b) {
    }
    b = 2; // error
    {
        int inner = 0;
        outer += inner;
    }
    inner = 2; // error
    outer = 4;
}
