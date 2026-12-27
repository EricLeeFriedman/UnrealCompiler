/* A structure is cast to no number, and nothing is cast to a structure it is not. */
struct foo { int a; };
struct bar { int a; };
union u { int i; struct foo s; };
void one(struct foo x, int i) { x = (struct foo)1; } // error
void two(struct foo x, int i) { i = (int)x; } // error
void three(struct foo x, struct bar y) { x = (struct foo)y; } // error
void four(struct foo *p) { long n = (long)*p; } // error
void fine(struct foo x, int i, union u v) { x = (struct foo)x; v = (union u)i; v = (union u)x; (void)x; i = (int)v.i; i = (int)x.a; }
