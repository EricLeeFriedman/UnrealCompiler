struct never;
extern void outside;
extern struct never one;

void f(struct never* p, void* q) {
    p++;                    // error
    p + 1;                  // error
    (struct never)*p;       // error
    q++;
    struct never* other = p;
}
void g(void) { void x; }    // error
