// flags: -Werror -Wcomment
// both lines start a comment, \
// so nothing is hidden
int a;
// indented too \
   // is fine
int b;
// error: this hides the next line \
int hidden;
int c; /* x /* y */  // error
/* /*/
/*/ */
#if 0
/* /* */
// skipped \
nothing
#endif
int d; /* /* and /* */  // error
#define M 1 /* /* */  // error
#ifdef M
int e; /* /* */  // error
#else
/* /* */
#endif
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wcomment"
/* /* */
#pragma clang diagnostic pop
/* /* */  // error
