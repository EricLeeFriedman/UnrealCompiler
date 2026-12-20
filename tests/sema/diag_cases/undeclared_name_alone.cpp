// A name nothing declares is an error where it stands alone: a condition, an expression statement, a return value.
void f() {
    if (nowhere1) {}      // error
    nowhere2;             // error
    switch (nowhere3) {}  // error
}
int g() { return nowhere4; }  // error
void h() {
L:
    void* p = &&L;
    (void)p;
}
