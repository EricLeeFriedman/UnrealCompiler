// The two type traits that C has too: the others are names in C.
struct S { int a; };
_Static_assert(__is_destructible(struct S) && __is_nothrow_destructible(int), "x");
int __is_class, __is_void(int);
int of(int a) { return __is_class + __is_void(a); }
