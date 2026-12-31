// predefines: #define __STDC_VERSION__ 202311L
typedef int x;
struct S { int x; x z; };
union U { int x; x y; struct { x q; } in; };
void g(struct S *s) { s->x = 1; s->z = 2; x local = 0; (void)local; }
static_assert(_Generic(u8"", unsigned char *: 1, char *: 0), "");
static_assert(_Generic(u8'a', unsigned char: 1, default: 0), "");
char ok[] = u8"text";
unsigned char also[] = u8"text";
