// flags: -Werror -Wmisleading-indentation
// Each line as clang 20 has it.
#define M(x) g(x)
void g(int);
void f(int a) {
    if (a)
        g(1);
        g(2);  // error
    if (a) g(1); g(2);
    while (a)
        g(1);
        g(2);  // error
    for (;a;)
      g(1);
      g(2);  // error
    if (a)
        g(1);
    else
        g(2);
        g(3);  // error
    if (a)
        g(1);
    else if (a)
        g(2);
        g(3);  // error
	if (a)
	    g(1);
	    g(2);  // error
    if (a)
        g(1);
#ifdef X
        g(2);
#endif
        g(3);
    if (a)
        g(1);
        M(2);
    if (a)
        g(1);
  g(2);
    if (a)
        ;
        g(1);  // error
    if (a)
        g(1);
        label: g(2);
    if (a) {
        g(1);
    }
        g(2);
    if (a)
        g(1); g(2);  // error
    if (a)
        g(1);
    g(2);
    if (a)
        g(1);
        /* not first */ g(2);
}
