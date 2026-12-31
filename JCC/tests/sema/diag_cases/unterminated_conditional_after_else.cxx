// An unterminated conditional is told at its "#if", not at the "#else" that follows.
#if 1  // error
int a;
#if 0
#endif
#else
int b;
