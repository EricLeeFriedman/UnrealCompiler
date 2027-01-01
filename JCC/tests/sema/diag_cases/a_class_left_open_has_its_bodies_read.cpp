// A class whose '}' was left out: its members' bodies are read all the same, and only the brace is said to be missing.
struct A {
    void f() {
        g();
        x = 1;
    }
    void g();
    int x;

void h() {}  // error
