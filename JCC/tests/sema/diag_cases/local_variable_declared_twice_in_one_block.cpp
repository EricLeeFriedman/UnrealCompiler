void parameter_again(int a) {
    int a;  // error
}
void same_block() {
    int a;
    int a;  // error
    { int a; }
}
void condition_again() {
    if (int x = 1) {
        int x;  // error
    } else {
        int x;  // error
    }
    for (int i = 0; ; ) {
        int i;  // error
    }
    for (int i = 0; ; ) {
        { int i; }
    }
}
void fine(int a) {
    { int a; }
    extern int e;
    extern int e;
    static int z;
}
