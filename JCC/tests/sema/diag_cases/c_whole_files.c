struct I { const int a; };
struct J { struct I i; int b; };
void assign(struct I i1, struct I i2, struct J j, struct J *p) {
    j.b = 1;
    p->b = 2;
    i1 = i2;                              // error
    j.i = i1;                             // error
    *p = j;                               // error
}

struct Self { struct Self field; };       // error
struct Self2 { struct Self2 *next; };

int g(void);
void cases(int n, long long big) {
    switch (n) {
        case 0 && g() ... 1 || g(): break;
        case 6: break;
        case 5 ... 7: break;              // error
        case g(): break;                  // error
    }
    switch (n) case 0x100000001LL: case 1: ;   // error
    switch (big) case 0x100000001LL: case 1: ;
}

int outer1;
int outer6(float);
int fine[];
void block(void) {
    extern float outer1;                  // error
    extern int outer6;                    // error
    extern int fine[3];
    extern float later;
}
int later;                                // error

void param(int x) {
    extern int x;                         // error
}

struct Redecl {
    int x;
    union { int x; float y; };            // error
    struct { int z; } named;
    int z;
};


int not_called(void);
void cases_that_call_nothing(int c) {
    switch (c) {
        case sizeof(not_called()): break;
        case _Generic(1, int: 30, default: not_called()): break;
        case __builtin_choose_expr(1, 20, not_called()): break;
        case (int)not_called(): break;  // error
    }
}
