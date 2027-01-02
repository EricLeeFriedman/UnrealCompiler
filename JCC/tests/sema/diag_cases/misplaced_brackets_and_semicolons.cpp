// flags: --messages
// Arrays written as Java writes them, and a ';' that is the one thing wrong before a ')' or ']' (clang: the same words).
int []first;  // error
// says: place the brackets after the name
int [5][2] second;  // error
struct Holder {
    int [3]member;  // error
    void take(int [] values);  // error
    int fine[3];
};
void calls(int a) {
    calls(a;);  // error
    // says: unexpected ';' before ')'
    int x[3];
    x[1;] = 0;  // error
    // says: unexpected ';' before ']'
    for (int i = 0; i < 3; ++i;) {}  // error
    for (;;) break;
    int pair[2] = {};
    auto [p, q] = pair;
}
void parameters(int a;) {}  // error
int braces[] = {1, 2, 3;};  // error
// says: unexpected ';' before '}'
int direct(3);
void taken() { int x(direct); int y = {x}; }
void locals() {
    int [] x = {1};  // error
    int [3][4] y;  // error
    int z[2] = {};
    z[0] = z[1];
}
