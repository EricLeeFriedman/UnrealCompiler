// Errors of C that C++ had too, or nearly: what has no size, members of a struct never defined, and others.
struct never;
struct later;
extern struct later given;
struct later { int a; };
struct bits { int narrow : 3; int whole; };
extern int unsized[];
extern int sized[];
int sized[4];

void g(void);
void (*pointer_to_g)(void);

void size(struct bits* b) {
    int x = sizeof(struct never);          // error
    x += sizeof(b->narrow);                // error
    x += sizeof unsized;                   // error
    x += sizeof sized + sizeof given + sizeof(struct later);
    x += sizeof(b->whole) + sizeof(b->narrow + 1) + sizeof(void) + sizeof g;
}

int member(struct never* p, struct later* q) {
    int y = p->a;                          // error
    return y + q->a;
}

void assign(void) {
    g = 0;                                 // error
    pointer_to_g = g;
}

void registers(void) {
    register int r = 0;
    int* p = &r;                           // error
    register int* q = &r - 0;              // error
    int* s = &*q;
}

int twice;
void twice(void);                          // error
struct tag { int a; };
int tag(void);
enum real { one_and_half = 1.5 };          // error
enum whole { two = 2, letter = 'a' };

// A second declaration may give an array its bound.
extern int again[10];
int again_size(void) {
    extern int again[];
    return sizeof(again);
}
