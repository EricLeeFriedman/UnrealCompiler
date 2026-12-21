// A variable or a bit-field made a smaller or another number by a list's initializer narrows.
int gi = 1;
long long gl = 2;
double gd = 1.0;
unsigned gu = 3;
const int ci = 5;
struct B { int i : 5; int j : 20; } gb;
char c1{ci};
char c2{gi};  // error
short s1[] = { gi, 2 };  // error
int i1{gl};  // error
float f1{gd};  // error
int i2{gd};  // error
int i3{gu};  // error
unsigned u1{gi};  // error
long long l1{gi};
double d1{gi};  // error
double d2{1.5f};
int i4 = {gi};
unsigned char uc{gb.i};  // error
short sh{gb.j};  // error
void f(int p, long q) {
    char a{p};  // error
    int b{q};
    long c{p};
    char d{'a'};
    int e[2] = {p, 3};
}
