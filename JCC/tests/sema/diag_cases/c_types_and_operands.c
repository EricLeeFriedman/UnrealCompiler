union u { int i; unsigned : 3; };
void take(union u);
typedef int fn(void);
enum e0;
int I;
float F;

_Atomic(int *) fine_atomic;
_Atomic(int) fine_atomic2;
register int in_a_register asm("rsp");
union u made = (union u)2;

_Atomic(int(void)) a1;               // error
_Atomic(int[10]) a2;                 // error
_Atomic(const int) a3;               // error
_Atomic(_Atomic(int)) a4;            // error
_Atomic fn a5;                       // error
register int reg1;                   // error
typedef int TA[I];                   // error
union u seven = 7;                   // error
struct s;
struct s *arrays(struct s z[]);      // error
void *voids(void l[2]);              // error

struct bits {
    int fine : 3;
    char : 8;
    int c : (1 + 0.25);              // error
    enum e0 f : 1;                   // (an int, for clang on Windows)
    char : 10;                       // error
};

void f(int x, int *p, void *v, char *q, _Complex int c) {
    take((union u)x);
    take((union u)&x);               // error
    take((union u)1.0);              // error
    static void *label = &&here;
    goto *label;
    int lengths[F];                  // error
    long d = p - p;
    long e = p - q;                  // error
    int both = x && (void)x;         // error
    switch (c) {                     // error
    }
    switch (x) {
        case 1: break;
        case c: break;               // error
    }
    goto *x;                         // error
here:;
}

char chars[4];
long long kept = (long long)&I;
char narrowed = (char)&I;            // error
float converted = (float)(long long)chars;  // error
