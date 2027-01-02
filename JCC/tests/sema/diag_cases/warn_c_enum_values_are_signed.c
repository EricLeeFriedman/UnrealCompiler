// flags: -Wconversion -Wsign-conversion
typedef enum { a = 0, b } Flag;
struct P { Flag f; };
static const unsigned long long four = 4;
void take(unsigned long long);
void g(struct P* p, int k, unsigned char m, unsigned char* out, float* v) {
    unsigned long long x = p->f; // error
    take(p->f); // error
    unsigned long long y = four * p->f; // error
    unsigned w = a;
    int i = p->f;
    v[0] = 4 * k * 3.14f; // error
    *out = k % m; // error
    (void)x; (void)y; (void)w; (void)i;
}
