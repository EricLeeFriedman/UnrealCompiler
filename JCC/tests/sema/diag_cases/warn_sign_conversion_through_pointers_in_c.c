// flags: -Wsign-conversion
typedef void (*fn)(unsigned int);
struct T { fn f; void (*g)(unsigned, int); };
static fn table[3];
void run(struct T* t, int n, unsigned u) {
  t->f(n); // error
  (*t->f)(n); // error
  (*t->g)(n, u); // error
  table[1](n); // error
  t->f(u);
}
