// A typedef's array bound read through sizeof is a constant at file scope.
typedef struct P { void *h; int d; } P, *PP;
typedef char asserted[(sizeof(((PP)0)->d) == 4) ? 1 : -1];
typedef char asserted[(sizeof(((P*)0)->h) == 8) ? 1 : -1];
typedef char bytes[sizeof(((P*)0)->d)];
bytes g;
_Static_assert(sizeof(g) == 4, "");
typedef char one[sizeof(1)];
_Static_assert(sizeof(one) == 4, "");
typedef char wrong[-1]; // error
int n;
typedef char variable[n]; // error
