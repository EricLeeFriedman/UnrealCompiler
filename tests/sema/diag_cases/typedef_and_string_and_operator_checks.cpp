// A typedef declared again as another type, a block function declared inline, a string too long for its
// array, and an operator function with no class or enumeration parameter.
typedef int I;
typedef I I;
typedef char I; // error
typedef struct S {} S;
typedef S S;
void f() {
    inline void g(); // error
    void h();
}
char a[1] = "f"; // error
char b[1] = "";
char c[2] = "f";
char d[5] = {"abcd"};
double operator+(double, double); // error
struct A { operator int(); };
A operator+(A, int);
int operator-(int, A);
int run() { return 0; }
