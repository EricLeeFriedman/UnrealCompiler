// flags: -Wextra-tokens
// -Wextra-tokens after the directives that take a name or a file and no more.
#define A 1
#ifdef A B  // error
#endif
#ifndef B || C  // error
#endif
#undef A B  // error
#ifdef A  // a comment is nothing
#endif
#undef A /* so is this */
#if 0
#ifdef A B
#endif
#endif
