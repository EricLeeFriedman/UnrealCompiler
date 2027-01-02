// flags: -Werror -Wfree-nonheap-object -Wliteral-range -Wtautological-compare
// clang 20 says each of these.
extern "C" void free(void*);
int gi;
struct S { int m; };
void f1(S* s, int* q) { int local; int arr[3]; free(&gi);  // error
    free(&local);  // error
    free(arr);  // error
    free(q); free(&s->m); free(&q[1]); }
bool f3(int x) { bool a = (8 & x) == 3;  // error
    bool b = (x & 8) != 4;  // error
    return a || b || (x & 8) == 8 || (x & 8) == 0 || (x | 1) == 3; }
float k1 = 1.4E-46f;  // error
float k2 = 3.4E+39f;  // error
double k3 = 2.0e-324;  // error
double k4 = 1.8e308;  // error
float k5 = 1.0e-45f, k6 = 3.4e38f, k7 = 0.0e999f;
double k8 = 1.7e308, k9 = 4.9e-324;
bool f4(float x) { return x == 3.14159; }  // error
bool f5(float x) { return x == 2.5 || x == 0.1f; }
bool f6(int x) { return x != 2 || x != 3; }  // error
bool f7(int x) { return x > 2 || x < 3; }  // error
bool f8(int x) { return x == 1 && x == 2; }  // error
bool f9(int x, int y) { return (x > 2 || x < 2) && (x >= 1 && x <= 5) && (x != 1 || y != 2) && x < 10; }
#define BOTH(x) ((x) != 2 || (x) != 3)
bool f10(int x) { return BOTH(x); }
