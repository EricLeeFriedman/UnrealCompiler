// flags: -Werror -Wunused-variable -Wunused-but-set-variable
// What a condition declares and nothing reads, and copies of a class that nothing reads.
struct P {};
const P* get();
int val();
struct D { ~D(); explicit operator bool() const; };
D mk();
struct N { int a; N(); };
struct M { N name; N held[2]; };
void f(M* m) {
    if (const P* p = get()) {} // error
    switch (int o = val()) { default: break; } // error
    while (int w = val()) break; // error
    for (; const P* q = get();) break; // error
    if (int v = val(); v) {}
    if (int y = val()) val(), y = 2;
    if (int used = val()) val(), (void)used;
    if (D d = mk()) {}
    if ([[maybe_unused]] int quiet = val()) {}
    const N a = m->name; // error
    const N b(m->name); // error
    N c = m->held[0]; // error
}
