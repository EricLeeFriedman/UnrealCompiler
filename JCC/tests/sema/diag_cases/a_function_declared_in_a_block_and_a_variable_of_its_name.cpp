// A block may not declare a function and a variable of one name.
void f() {
    int M();
    int M = 0; // error
}
void g() {
    int x = 0;
    int x(int); // error
}
int M();
void h() {
    int M = 0;
    struct N {};
    int N();
    { int x(int); int y = 0; (void)y; }
    int x = 0;
}
