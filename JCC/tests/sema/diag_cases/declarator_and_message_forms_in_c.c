int f(int [static]); // error
int g(int a[static 3][static 3]); // error
void h(int a[const]); int x[const 3]; // error
int i(int a[static 3], int b[const static 2], int c[*], int d[restrict]);
_Static_assert(sizeof(int) == 4, 1); // error
_Static_assert(sizeof(int) == 4, "four" " bytes");
float s5[] = "no"; // error
char s6[] = "yes"; unsigned char s7[3] = "ok"; const char *s8[] = { "a", "b" };
#define MISSING_ARG(x) #@ y // error
#define CHARIZE(x) #@x
#pragma clang optimize off
#pragma clang optimize on top // error
#pragma clang deprecated // error
#pragma clang final // error
void j(int a) { (int(void))a; } // error
int k(float _Complex c) { return c < 10; } // error
int l(float _Complex c) { return c == 10; }
