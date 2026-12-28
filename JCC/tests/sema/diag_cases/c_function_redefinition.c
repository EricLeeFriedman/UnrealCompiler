// In C a function defined twice is an error, as in C++; an inline or extern function may be defined again.
int f(int a) { return 0; }
int f(int);
int f(int a) { return 0; }  // error
inline int g(int a) { return a; }
int g(int a) { return a; }
void block() {
    struct G { int x; };
    struct G { int y; };  // error
}
struct Y { int a; };
void other() { struct Y { int b; }; }
