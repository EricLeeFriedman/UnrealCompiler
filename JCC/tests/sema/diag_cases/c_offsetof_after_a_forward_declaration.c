typedef struct W W;
typedef struct O O;
struct O { int hdr; W *world; int entity; };
int a[__builtin_offsetof(O, world) == 8 ? 1 : -1];
unsigned long long b = __builtin_offsetof(struct O, entity);
struct W { int observable; };
unsigned long long c = __builtin_offsetof(W, observable);
unsigned long long d = __builtin_offsetof(O, nothing);              // error
