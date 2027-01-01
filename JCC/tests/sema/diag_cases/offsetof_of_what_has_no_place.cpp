// __builtin_offsetof takes a member that has a place in an object.
struct Base { int b; };
struct A : Base { int foo[3]; static int y; void m(); };
struct S { enum E { e }; int q; };
int a1 = __builtin_offsetof(A, y); // error
int a2 = __builtin_offsetof(A, m); // error
int a3 = __builtin_offsetof(S, e); // error
int a4 = __builtin_offsetof(A, foo[1]);
int a5 = __builtin_offsetof(A, b);
int a6 = __builtin_offsetof(S, q);
