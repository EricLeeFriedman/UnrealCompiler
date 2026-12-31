typedef void Void;
int X;
void ok(void);
void ok2(const void *, void *);
void ok3(int (*)(void), Void *);
void ok4(Void);
void ok5(register int);
char fits[1LL << 40];
extern char largest[(1ULL << 61) - 1];
void ok6(__attribute__((unused)) void);

void sizes(void) {
    X = sizeof(int (int, void));     // error
    X = sizeof(int (void, ...));     // error
    X = sizeof(int (int, Void));     // error
}
void a(void []());                   // error
void b(void p[]());                  // error
void c(register void);               // error
void d(void register);               // error
int e[2147483647U][2147483647U];     // error
typedef char f[1LL << 61];           // error
